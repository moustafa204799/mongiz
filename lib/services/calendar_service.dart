import 'package:extension_google_sign_in_as_googleapis_auth/extension_google_sign_in_as_googleapis_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:googleapis/calendar/v3.dart' as cal;
import 'package:uuid/uuid.dart';
import '../models/shift_settings.dart';
import '../models/work_log.dart';
import 'database_service.dart';

class CalendarService {
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: [
      cal.CalendarApi.calendarEventsReadonlyScope,
    ],
  );

  final DatabaseService _dbService = DatabaseService();

  // Cache for fetched holidays during a session to avoid repeated API requests
  final Map<String, String> _holidayCache = {};

  // Singleton
  static final CalendarService _instance = CalendarService._internal();
  factory CalendarService() => _instance;
  CalendarService._internal();

  Future<GoogleSignInAccount?> signIn() async {
    return await _googleSignIn.signIn();
  }

  Future<void> signOut() async {
    await _googleSignIn.signOut();
  }

  Future<bool> isSignedIn() async {
    return await _googleSignIn.isSignedIn();
  }

  GoogleSignInAccount? get currentUser => _googleSignIn.currentUser;

  // Sync calendar events for a specific date range
  Future<int> syncCalendarEvents(DateTime start, DateTime end) async {
    final bool loggedIn = await isSignedIn();
    if (!loggedIn) {
      final account = await signIn();
      if (account == null) throw Exception("تم إلغاء تسجيل الدخول بجوجل");
    }

    final client = await _googleSignIn.authenticatedClient();
    if (client == null) throw Exception("تعذر الحصول على مصادقة جوجل");

    final calendarApi = cal.CalendarApi(client);

    // Fetch registered shifts to match titles
    final shifts = await _dbService.getShifts();
    if (shifts.isEmpty) {
      return 0; // No shifts to match
    }

    // Prepare date range for API
    final timeMin = start.toUtc();
    final timeMax = end.toUtc();

    // 1. Fetch holidays from Google Calendar API to cache them
    try {
      final holidayEvents = await calendarApi.events.list(
        'ar.egypt#holiday@group.v.calendar.google.com',
        timeMin: timeMin,
        timeMax: timeMax,
        singleEvents: true,
      );

      if (holidayEvents.items != null) {
        for (final item in holidayEvents.items!) {
          final eventDate = item.start?.date ?? item.start?.dateTime;
          if (eventDate != null && item.summary != null) {
            final dateStr = _formatDateKey(eventDate);
            _holidayCache[dateStr] = item.summary!;
          }
        }
      }
    } catch (e) {
      // Fallback to offline holidays is handled automatically in isDatePublicHoliday
      debugPrint(
        "خطأ أثناء جلب العطلات من جوجل: $e. سيتم استخدام النسخة الاحتياطية.",
      );
    }

    // 2. Fetch user primary calendar events
    cal.Events events;
    try {
      events = await calendarApi.events.list(
        'primary',
        timeMin: timeMin,
        timeMax: timeMax,
        singleEvents: true,
      );
    } catch (e) {
      if (e.toString().contains('403') || e.toString().toLowerCase().contains('permission')) {
        throw Exception("حدث خطأ في صلاحيات التقويم. الرجاء تسجيل الخروج والدخول مرة أخرى مع إعطاء صلاحية التقويم.");
      }
      rethrow;
    }

    if (events.items == null || events.items!.isEmpty) {
      return 0;
    }

    int importedCount = 0;
    final uuidGen = const Uuid();

    for (final event in events.items!) {
      final title = event.summary;
      if (title == null || title.isEmpty) continue;

      // Match title with our registered shifts (case-insensitive partial match)
      ShiftSettings? matchedShift;
      for (final shift in shifts) {
        if (title.trim().toLowerCase().contains(shift.title.trim().toLowerCase())) {
          matchedShift = shift;
          break;
        }
      }

      if (matchedShift != null) {
        // Check if already imported
        final existingLog = await _dbService.getWorkLogByGoogleEventId(
          event.id!,
        );
        if (existingLog == null) {
          // Parse event date
          DateTime eventDate;
          double hours = matchedShift.defaultHours; // Default hours from shift settings if all-day event
          if (event.start?.dateTime != null) {
            eventDate = event.start!.dateTime!.toLocal();
            if (event.end?.dateTime != null) {
              hours =
                  event.end!.dateTime!
                      .difference(event.start!.dateTime!)
                      .inMinutes /
                  60.0;
            }
          } else if (event.start?.date != null) {
            eventDate = event.start!.date!.toLocal();
          } else {
            continue;
          }

          // Check if this date is a holiday
          final holidayCheck = isDatePublicHoliday(eventDate);

          // Create new work log
          final newLog = AdvancedWorkLog()
            ..uuid = uuidGen.v4()
            ..date = DateTime(eventDate.year, eventDate.month, eventDate.day)
            ..shiftSettingsId = matchedShift.uuid
            ..casesCount = 0
            ..hoursWorked = hours
            ..notes = event.description ?? 'مستورد تلقائياً من تقويم جوجل'
            ..googleEventId = event.id
            ..isPublicHoliday = holidayCheck.key
            ..holidayName = holidayCheck.value
            ..totalEarnings = 0.0; // Handled by DatabaseService.saveWorkLog

          await _dbService.saveWorkLog(newLog);
          importedCount++;
        }
      }
    }

    return importedCount;
  }

  String _formatDateKey(DateTime dt) {
    return "${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}";
  }

  // Check if a date is a public holiday in Egypt (checks cache first, then fallback JSON)
  MapEntry<bool, String?> isDatePublicHoliday(DateTime date) {
    final key = _formatDateKey(date);
    if (_holidayCache.containsKey(key)) {
      return MapEntry(true, _holidayCache[key]);
    }

    // Offline fallback from local JSON
    final fallbackHoliday = _offlineHolidays[key];
    if (fallbackHoliday != null) {
      return MapEntry(true, fallbackHoliday);
    }

    return const MapEntry(false, null);
  }

  // Local static holidays JSON data structure
  // Includes public holidays in Egypt for 2026-2030 (key dates + estimated feasts)
  static const Map<String, String> _offlineHolidays = {
    // 2026
    "2026-01-07": "عيد الميلاد المجيد",
    "2026-01-25": "عيد الشرطة وثورة 25 يناير",
    "2026-03-20": "عيد الفطر المبارك (تقديري)",
    "2026-03-21": "عيد الفطر المبارك (تقديري)",
    "2026-03-22": "عيد الفطر المبارك (تقديري)",
    "2026-04-13": "شم النسيم",
    "2026-04-25": "عيد تحرير سيناء",
    "2026-05-01": "عيد العمال",
    "2026-05-27": "عيد الأضحى المبارك (تقديري)",
    "2026-05-28": "عيد الأضحى المبارك (تقديري)",
    "2026-05-29": "عيد الأضحى المبارك (تقديري)",
    "2026-06-16": "رأس السنة الهجرية (تقديري)",
    "2026-06-30": "ثورة 30 يونيو",
    "2026-07-23": "عيد ثورة 23 يوليو",
    "2026-08-25": "المولد النبوي الشريف (تقديري)",
    "2026-10-06": "عيد القوات المسلحة",

    // 2027
    "2027-01-07": "عيد الميلاد المجيد",
    "2027-01-25": "عيد الشرطة وثورة 25 يناير",
    "2027-03-09": "عيد الفطر المبارك (تقديري)",
    "2027-03-10": "عيد الفطر المبارك (تقديري)",
    "2027-03-11": "عيد الفطر المبارك (تقديري)",
    "2027-05-01": "عيد العمال",
    "2027-05-03": "شم النسيم",
    "2027-05-16": "عيد الأضحى المبارك (تقديري)",
    "2027-05-17": "عيد الأضحى المبارك (تقديري)",
    "2027-05-18": "عيد الأضحى المبارك (تقديري)",
    "2027-06-06": "رأس السنة الهجرية (تقديري)",
    "2027-06-30": "ثورة 30 يونيو",
    "2027-07-23": "عيد ثورة 23 يوليو",
    "2027-08-15": "المولد النبوي الشريف (تقديري)",
    "2027-10-06": "عيد القوات المسلحة",

    // 2028
    "2028-01-07": "عيد الميلاد المجيد",
    "2028-01-25": "عيد الشرطة وثورة 25 يناير",
    "2028-02-27": "عيد الفطر المبارك (تقديري)",
    "2028-02-28": "عيد الفطر المبارك (تقديري)",
    "2028-02-29": "عيد الفطر المبارك (تقديري)",
    "2028-04-17": "شم النسيم",
    "2028-04-25": "عيد تحرير سيناء",
    "2028-05-01": "عيد العمال",
    "2028-05-05": "عيد الأضحى المبارك (تقديري)",
    "2028-05-06": "عيد الأضحى المبارك (تقديري)",
    "2028-05-07": "عيد الأضحى المبارك (تقديري)",
    "2028-05-25": "رأس السنة الهجرية (تقديري)",
    "2028-06-30": "ثورة 30 يونيو",
    "2028-07-23": "عيد ثورة 23 يوليو",
    "2028-08-03": "المولد النبوي الشريف (تقديري)",
    "2028-10-06": "عيد القوات المسلحة",

    // 2029
    "2029-01-07": "عيد الميلاد المجيد",
    "2029-01-25": "عيد الشرطة وثورة 25 يناير",
    "2029-02-15": "عيد الفطر المبارك (تقديري)",
    "2029-02-16": "عيد الفطر المبارك (تقديري)",
    "2029-02-17": "عيد الفطر المبارك (تقديري)",
    "2029-04-09": "شم النسيم",
    "2029-04-25": "عيد تحرير سيناء / عيد الأضحى المبارك (تقديري)",
    "2029-04-26": "عيد الأضحى المبارك (تقديري)",
    "2029-04-27": "عيد الأضحى المبارك (تقديري)",
    "2029-05-01": "عيد العمال",
    "2029-05-15": "رأس السنة الهجرية (تقديري)",
    "2029-06-30": "ثورة 30 يونيو",
    "2029-07-23": "عيد ثورة 23 يوليو",
    "2029-07-24": "المولد النبوي الشريف (تقديري)",
    "2029-10-06": "عيد القوات المسلحة",

    // 2030
    "2030-01-07": "عيد الميلاد المجيد",
    "2030-01-25": "عيد الشرطة وثورة 25 يناير",
    "2030-02-04": "عيد الفطر المبارك (تقديري)",
    "2030-02-05": "عيد الفطر المبارك (تقديري)",
    "2030-02-06": "عيد الفطر المبارك (تقديري)",
    "2030-04-14": "عيد الأضحى المبارك (تقديري)",
    "2030-04-15": "عيد الأضحى المبارك (تقديري)",
    "2030-04-16": "عيد الأضحى المبارك (تقديري)",
    "2030-04-25": "عيد تحرير سيناء",
    "2030-04-29": "شم النسيم",
    "2030-05-01": "عيد العمال",
    "2030-05-04": "رأس السنة الهجرية (تقديري)",
    "2030-06-30": "ثورة 30 يونيو",
    "2030-07-13": "المولد النبوي الشريف (تقديري)",
    "2030-07-23": "عيد ثورة 23 يوليو",
    "2030-10-06": "عيد القوات المسلحة",
  };
}
