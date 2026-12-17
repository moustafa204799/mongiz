import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import '../pages/add_edit_work_log_page.dart';
import '../models/work_log.dart';

class NotificationService {
  final FlutterLocalNotificationsPlugin _notificationsPlugin = FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  // Global Navigator Key for opening pages directly from notification taps
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  // Singleton
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  Future<void> init() async {
    if (_initialized) return;

    // Initialize Timezones and set local to Cairo by default
    tz.initializeTimeZones();
    try {
      tz.setLocalLocation(tz.getLocation('Africa/Cairo'));
    } catch (_) {
      // Fallback in case Africa/Cairo is missing
    }

    // Android Settings: Using default app launcher icon
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    // iOS Settings
    const DarwinInitializationSettings initializationSettingsDarwin =
        DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );

    const InitializationSettings initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsDarwin,
    );

    await _notificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        _handleNotificationTap(response);
      },
    );
    _initialized = true;

    // Automatically request permissions and schedule reminder
    await requestPermissions();
    await scheduleDailyReminder();
  }

  void _handleNotificationTap(NotificationResponse response) {
    final actionId = response.actionId;
    if (actionId == 'confirm_attendance' || actionId == 'log_absence') {
      // Wait a tiny bit for the UI/Navigator to settle down
      Future.delayed(const Duration(milliseconds: 300), () {
        navigatorKey.currentState?.push(
          MaterialPageRoute(
            builder: (_) => AddEditWorkLogPage(
              initialStatus: actionId == 'log_absence' ? WorkLogStatus.absent : WorkLogStatus.attended,
            ),
          ),
        );
      });
    }
  }

  Future<void> requestPermissions() async {
    // Request permission on Android 13+
    final androidPlugin = _notificationsPlugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    if (androidPlugin != null) {
      await androidPlugin.requestNotificationsPermission();
    }

    // Request iOS permissions
    final iosPlugin = _notificationsPlugin
        .resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>();
    if (iosPlugin != null) {
      await iosPlugin.requestPermissions(
        alert: true,
        badge: true,
        sound: true,
      );
    }
  }

  Future<void> scheduleDailyReminder() async {
    await _notificationsPlugin.zonedSchedule(
      0,
      'تذكير مُنجِز اليومي 📱',
      'هل انتهيت من العمل اليوم؟ لا تنسَ تأكيد حضور الشفت الخاص بك في التطبيق.',
      _nextInstanceOfEightPM(),
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'daily_reminders_channel',
          'التذكيرات اليومية',
          channelDescription: 'تذكير يومي لتسجيل حضور وغياب الشفتات المجدولة',
          importance: Importance.max,
          priority: Priority.high,
          actions: <AndroidNotificationAction>[
            AndroidNotificationAction(
              'confirm_attendance',
              'تأكيد الحضور ✅',
              showsUserInterface: true,
            ),
            AndroidNotificationAction(
              'log_absence',
              'تسجيل غياب ❌',
              showsUserInterface: true,
            ),
          ],
        ),
        iOS: DarwinNotificationDetails(),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

  tz.TZDateTime _nextInstanceOfEightPM() {
    final tz.TZDateTime now = tz.TZDateTime.now(tz.local);
    tz.TZDateTime scheduledDate =
        tz.TZDateTime(tz.local, now.year, now.month, now.day, 20, 0); // 8:00 PM
    if (scheduledDate.isBefore(now)) {
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    }
    return scheduledDate;
  }

  Future<void> notifyMissedDays(int missedCount) async {
    if (!_initialized || missedCount <= 0) return;
    await _notificationsPlugin.show(
      1,
      'أيام عمل غير مسجلة ⏰',
      'لديك $missedCount شفتات مجدولة من أيام سابقة لم يتم تسجيلها بعد.',
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'missed_days_channel',
          'تنبيهات الأيام الفائتة',
          channelDescription: 'تنبيه عند وجود شفتات مجدولة سابقة غير مسجلة',
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: DarwinNotificationDetails(),
      ),
    );
  }
}
