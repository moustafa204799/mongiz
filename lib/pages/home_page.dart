import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' as intl;
import '../cubits/work_log_cubit.dart';
import '../cubits/shift_cubit.dart';
import '../cubits/places/places_cubit.dart';
import '../models/work_log.dart';
import '../models/shift_settings.dart';
import 'shift_settings_page.dart';
import 'places_page.dart';
import 'add_edit_work_log_page.dart';
import 'reports_page.dart';
import 'place_dashboard_page.dart';
import 'package:uuid/uuid.dart';
import '../services/calendar_service.dart';
import '../services/backup_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final intl.DateFormat _dateFormatter = intl.DateFormat('EEEE, d MMMM yyyy', 'ar');

  @override
  void initState() {
    super.initState();
    print("[DEBUG HOMEPAGE] initState starting...");
    context.read<PlacesCubit>().loadPlaces();
    print("[DEBUG HOMEPAGE] places load called.");
    context.read<ShiftCubit>().loadShifts();
    print("[DEBUG HOMEPAGE] shifts load called.");
    context.read<WorkLogCubit>().loadLogs();
    print("[DEBUG HOMEPAGE] logs load called.");
    print("[DEBUG HOMEPAGE] initState finished.");
  }

  bool _isSameDay(DateTime d1, DateTime d2) {
    return d1.year == d2.year && d1.month == d2.month && d1.day == d2.day;
  }

  void _showBackupRestoreDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1E293B),
          title: const Text('النسخ الاحتياطي والاستعادة', style: TextStyle(color: Colors.white, fontFamily: 'Cairo')),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'يمكنك تصدير كافة الأماكن، الشفتات وسجلات العمل كملف احتياطي ومشاركته لحماية بياناتك، أو استيراد ملف سابق لاسترجاع بياناتك.',
                style: TextStyle(color: Colors.white70, fontSize: 13, fontFamily: 'Cairo'),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                icon: const Icon(Icons.cloud_upload, color: Colors.white),
                label: const Text('تصدير نسخة احتياطية (تصدير)', style: TextStyle(color: Colors.white, fontFamily: 'Cairo')),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  minimumSize: const Size(double.infinity, 45),
                ),
                onPressed: () async {
                  Navigator.pop(dialogContext);
                  try {
                    await BackupService().exportBackup("all");
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('تم تصدير النسخة الاحتياطية بنجاح', style: TextStyle(fontFamily: 'Cairo'))),
                      );
                    }
                  } catch (e) {
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('خطأ أثناء التصدير: $e', style: const TextStyle(fontFamily: 'Cairo'))),
                      );
                    }
                  }
                },
              ),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                icon: const Icon(Icons.cloud_download, color: Colors.white),
                label: const Text('استيراد نسخة احتياطية (استعادة)', style: TextStyle(color: Colors.white, fontFamily: 'Cairo')),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF10B981),
                  minimumSize: const Size(double.infinity, 45),
                ),
                onPressed: () async {
                  Navigator.pop(dialogContext);
                  // Confirm overwriting existing data
                  showDialog(
                    context: context,
                    builder: (confirmContext) {
                      return AlertDialog(
                        backgroundColor: const Color(0xFF1E293B),
                        title: const Text('تأكيد الاستعادة', style: TextStyle(color: Colors.white, fontFamily: 'Cairo')),
                        content: const Text(
                          'تنبيه: سيؤدي استيراد النسخة الاحتياطية إلى استبدال كافة البيانات الحالية بالتطبيق. هل تريد الاستمرار؟',
                          style: TextStyle(color: Colors.white70, fontFamily: 'Cairo'),
                        ),
                        actions: [
                          TextButton(
                            child: const Text('إلغاء', style: TextStyle(color: Colors.white70, fontFamily: 'Cairo')),
                            onPressed: () => Navigator.pop(confirmContext),
                          ),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
                            child: const Text('استبدال واستعادة', style: TextStyle(color: Colors.white, fontFamily: 'Cairo')),
                            onPressed: () async {
                              Navigator.pop(confirmContext);
                              try {
                                final success = await BackupService().importBackup();
                                if (success && context.mounted) {
                                  context.read<PlacesCubit>().loadPlaces();
                                  context.read<ShiftCubit>().loadShifts();
                                  context.read<WorkLogCubit>().loadLogs();
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('تم استعادة البيانات بنجاح 🚀', style: TextStyle(fontFamily: 'Cairo'))),
                                  );
                                }
                              } catch (e) {
                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('خطأ أثناء الاستيراد: $e', style: const TextStyle(fontFamily: 'Cairo'))),
                                  );
                                }
                              }
                            },
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('إغلاق', style: TextStyle(color: Colors.white70, fontFamily: 'Cairo')),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    print("[DEBUG HOMEPAGE] building...");
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E293B),
        elevation: 0,
        title: const Text(
          "مُنجِز",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      drawer: Drawer(
        backgroundColor: const Color(0xFF0F172A),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Color(0xFF1E293B)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.check_circle_outline, color: Colors.blueAccent, size: 50),
                  SizedBox(height: 10),
                  Text(
                    'تطبيق مُنجِز',
                    style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold, fontFamily: 'Cairo'),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.place, color: Colors.amber),
              title: const Text('إدارة الأماكن', style: TextStyle(fontFamily: 'Cairo', color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (_) => const PlacesPage())).then((_) {
                  if (context.mounted) {
                    context.read<PlacesCubit>().loadPlaces();
                    context.read<ShiftCubit>().loadShifts();
                    context.read<WorkLogCubit>().loadLogs();
                  }
                });
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings, color: Colors.blue),
              title: const Text('إدارة الشفتات', style: TextStyle(fontFamily: 'Cairo', color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (_) => const ShiftSettingsPage())).then((_) {
                  if (context.mounted) {
                    context.read<ShiftCubit>().loadShifts();
                    context.read<WorkLogCubit>().loadLogs();
                  }
                });
              },
            ),
            ListTile(
              leading: const Icon(Icons.bar_chart, color: Color(0xFF10B981)),
              title: const Text('التقارير والإحصائيات', style: TextStyle(fontFamily: 'Cairo', color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (_) => const ReportsPage()));
              },
            ),
            const Divider(color: Colors.white10),
            ListTile(
              leading: const Icon(Icons.backup, color: Colors.purpleAccent),
              title: const Text('النسخ الاحتياطي والاستعادة', style: TextStyle(fontFamily: 'Cairo', color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                _showBackupRestoreDialog(context);
              },
            ),
          ],
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          context.read<PlacesCubit>().loadPlaces();
          context.read<ShiftCubit>().loadShifts();
          context.read<WorkLogCubit>().loadLogs();
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 20),
              _buildPlacesRow(),
              const SizedBox(height: 20),
              _buildExpectedShiftsToday(),
              const SizedBox(height: 25),
              _buildFinancialOverview(),
              const SizedBox(height: 25),
              const Text("سجلات العمل الأخيرة", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              _buildLogsList(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    final now = DateTime.now();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("مرحباً بك في مُنجِز 👋", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(_dateFormatter.format(now), style: TextStyle(color: Colors.grey[400], fontSize: 14)),
      ],
    );
  }

  Widget _buildExpectedShiftsToday() {
    print("[DEBUG HOMEPAGE] _buildExpectedShiftsToday called.");
    return BlocBuilder<ShiftCubit, ShiftState>(
      builder: (context, shiftState) {
        print("[DEBUG HOMEPAGE] _buildExpectedShiftsToday ShiftState: ${shiftState.shifts.length} shifts, isLoading: ${shiftState.isLoading}");
        return BlocBuilder<WorkLogCubit, WorkLogState>(
          builder: (context, logState) {
            print("[DEBUG HOMEPAGE] _buildExpectedShiftsToday WorkLogState: ${logState.logs.length} logs, isLoading: ${logState.isLoading}");
            final now = DateTime.now();
            final todayWeekday = now.weekday;

            // Find expected shifts for today
            final expectedShifts = shiftState.shifts.where((s) => s.scheduledDays.contains(todayWeekday)).toList();

            // Find missed shifts from earlier this month (up to yesterday)
            final List<MapEntry<DateTime, ShiftSettings>> missedShifts = [];
            for (int day = 1; day < now.day; day++) {
              final pastDate = DateTime(now.year, now.month, day);
              for (final shift in shiftState.shifts) {
                if (shift.scheduledDays.contains(pastDate.weekday)) {
                  final logged = logState.logs.any(
                    (log) => log.shiftSettingsId == shift.uuid && _isSameDay(log.date, pastDate),
                  );
                  if (!logged) {
                    missedShifts.add(MapEntry(pastDate, shift));
                  }
                }
              }
            }

            if (expectedShifts.isEmpty && missedShifts.isEmpty) {
              return _buildCardWrapper(
                child: const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Center(child: Text('لا توجد شفتات مجدولة لك اليوم. استمتع بيومك!', style: TextStyle(color: Colors.white70))),
                ),
              );
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (expectedShifts.isNotEmpty) ...[
                  const Text("شفتات اليوم المتوقعة", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  ...expectedShifts.map((shift) {
                    final isLogged = logState.logs.any((log) => log.shiftSettingsId == shift.uuid && _isSameDay(log.date, now));
                    return _buildExpectedShiftCard(shift, isLogged);
                  }),
                ],
                if (missedShifts.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Text(
                    "شفتات فائتة غير مسجلة (${missedShifts.length})",
                    style: const TextStyle(color: Colors.orangeAccent, fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  ...missedShifts.map((entry) {
                    final pastDate = entry.key;
                    final shift = entry.value;
                    return Card(
                      color: const Color(0xFF1E293B),
                      margin: const EdgeInsets.only(bottom: 8),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      child: ListTile(
                        leading: const Icon(Icons.warning_amber_rounded, color: Colors.orangeAccent),
                        title: Text(shift.title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        subtitle: Text(
                          "${pastDate.year}/${pastDate.month}/${pastDate.day}",
                          style: const TextStyle(color: Colors.white70, fontSize: 12),
                        ),
                        trailing: ElevatedButton(
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.orangeAccent, foregroundColor: Colors.black),
                          onPressed: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => AddEditWorkLogPage(
                                  initialDate: pastDate,
                                  initialStatus: WorkLogStatus.attended,
                                ),
                              ),
                            );
                            if (context.mounted) {
                              context.read<WorkLogCubit>().loadLogs();
                            }
                          },
                          child: const Text('تسجيل'),
                        ),
                      ),
                    );
                  }),
                ],
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildExpectedShiftCard(ShiftSettings shift, bool isLogged) {
    return BlocBuilder<PlacesCubit, PlacesState>(
      builder: (context, placesState) {
        final place = placesState.places.where((p) => p.uuid == shift.placeId).firstOrNull;
        
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: isLogged ? Colors.green.withValues(alpha: 0.5) : Colors.orange.withValues(alpha: 0.5)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: place != null ? Color(place.colorValue) : Colors.grey,
                      radius: 16,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '${shift.title} (${place?.name ?? 'مكان محذوف'})',
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ),
                    if (isLogged)
                      const Icon(Icons.check_circle, color: Colors.green)
                  ],
                ),
                const SizedBox(height: 16),
                if (!isLogged)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                        onPressed: () => _confirmAttendance(shift),
                        icon: const Icon(Icons.check, color: Colors.white),
                        label: const Text('تأكيد الحضور', style: TextStyle(color: Colors.white)),
                      ),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
                        onPressed: () => _logAbsence(shift),
                        icon: const Icon(Icons.close, color: Colors.white),
                        label: const Text('تسجيل غياب', style: TextStyle(color: Colors.white)),
                      ),
                    ],
                  )
                else
                  const Center(child: Text('تم تسجيل استجابتك لهذا الشفت بنجاح.', style: TextStyle(color: Colors.green))),
              ],
            ),
          ),
        );
      }
    );
  }

  void _confirmAttendance(ShiftSettings shift) async {
    final now = DateTime.now();
    final holidayCheck = CalendarService().isDatePublicHoliday(now);
    
    // Calculate initial earnings based on calculation method of the shift
    double initialEarnings = 0.0;
    switch (shift.calculationMethod) {
      case CalculationMethod.fixed:
        initialEarnings = shift.baseRate;
        break;
      case CalculationMethod.perHour:
        initialEarnings = shift.defaultHours * shift.baseRate;
        break;
      case CalculationMethod.perCase:
        initialEarnings = shift.baseRate; // 0 cases initially
        break;
    }

    final newLog = AdvancedWorkLog()
      ..uuid = const Uuid().v4()
      ..date = now
      ..shiftSettingsId = shift.uuid
      ..status = WorkLogStatus.attended
      ..hoursWorked = shift.defaultHours
      ..casesCount = 0
      ..totalEarnings = initialEarnings
      ..isPublicHoliday = holidayCheck.key
      ..holidayName = holidayCheck.value;
      
    final workLogCubit = context.read<WorkLogCubit>();
    final value = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => AddEditWorkLogPage(workLog: newLog)),
    );
    if (value == true) {
      workLogCubit.loadLogs();
    }
  }

  void _logAbsence(ShiftSettings shift) {
    final noteController = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('تسجيل غياب'),
        content: TextField(
          controller: noteController,
          decoration: const InputDecoration(labelText: 'سبب الغياب (اختياري)'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('إلغاء')),
          ElevatedButton(
            onPressed: () {
              final now = DateTime.now();
              final holidayCheck = CalendarService().isDatePublicHoliday(now);
              final log = AdvancedWorkLog()
                ..uuid = const Uuid().v4()
                ..date = now
                ..shiftSettingsId = shift.uuid
                ..status = WorkLogStatus.absent
                ..hoursWorked = 0.0
                ..casesCount = 0
                ..totalEarnings = 0.0
                ..isPublicHoliday = holidayCheck.key
                ..holidayName = holidayCheck.value
                ..absenceReason = noteController.text.trim();
              
              context.read<WorkLogCubit>().addWorkLog(log);
              Navigator.pop(ctx);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            child: const Text('تأكيد الغياب', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _buildCardWrapper({required Widget child}) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      child: child,
    );
  }

  Widget _buildFinancialOverview() {
    print("[DEBUG HOMEPAGE] _buildFinancialOverview called.");
    return BlocBuilder<WorkLogCubit, WorkLogState>(
      builder: (context, state) {
        print("[DEBUG HOMEPAGE] _buildFinancialOverview WorkLogState: ${state.logs.length} logs, isLoading: ${state.isLoading}");
        if (state.isLoading) return const Center(child: CircularProgressIndicator());

        final now = DateTime.now();
        double totalEarnings = 0;
        for (final log in state.logs) {
          if (log.date.year == now.year && log.date.month == now.month) {
            totalEarnings += log.totalEarnings;
          }
        }

        return Container(
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Color(0xFF2563EB), Color(0xFF1D4ED8)]),
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("المُحصّل الفعلي (هذا الشهر)", style: TextStyle(color: Colors.white70, fontSize: 14)),
              const SizedBox(height: 4),
              Text("${totalEarnings.toStringAsFixed(2)} ج.م", style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLogsList() {
    print("[DEBUG HOMEPAGE] _buildLogsList called.");
    return BlocBuilder<WorkLogCubit, WorkLogState>(
      builder: (context, state) {
        print("[DEBUG HOMEPAGE] _buildLogsList WorkLogState: ${state.logs.length} logs, isLoading: ${state.isLoading}");
        if (state.isLoading && state.logs.isEmpty) return const Center(child: CircularProgressIndicator());
        if (state.logs.isEmpty) return const Center(child: Text("لا توجد سجلات", style: TextStyle(color: Colors.white70)));

        return BlocBuilder<ShiftCubit, ShiftState>(
          builder: (context, shiftState) {
            print("[DEBUG HOMEPAGE] _buildLogsList ShiftState: ${shiftState.shifts.length} shifts, isLoading: ${shiftState.isLoading}");
            final shiftMap = {for (var s in shiftState.shifts) s.uuid: s};

            return ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: state.logs.length > 5 ? 5 : state.logs.length,
              itemBuilder: (context, index) {
                final log = state.logs[index];
                final shift = log.shiftSettingsId != null ? shiftMap[log.shiftSettingsId!] : null;
                return _buildLogCard(log, shift);
              },
            );
          },
        );
      },
    );
  }

  Widget _buildLogCard(AdvancedWorkLog log, ShiftSettings? shift) {
    final dateStr = intl.DateFormat('yyyy/MM/dd').format(log.date);
    
    return BlocBuilder<PlacesCubit, PlacesState>(
      builder: (context, placesState) {
        final place = shift != null ? placesState.places.where((p) => p.uuid == shift.placeId).firstOrNull : null;
        
        final isAbsent = log.status == WorkLogStatus.absent;
        
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white10),
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            onTap: () async {
              final workLogCubit = context.read<WorkLogCubit>();
              final val = await Navigator.push(context, MaterialPageRoute(builder: (_) => AddEditWorkLogPage(workLog: log)));
              if (val == true) {
                workLogCubit.loadLogs();
              }
            },
            leading: CircleAvatar(
              backgroundColor: isAbsent ? Colors.red.withValues(alpha: 0.2) : Colors.blue.withValues(alpha: 0.2),
              child: Icon(isAbsent ? Icons.person_off : Icons.check_circle, color: isAbsent ? Colors.red : Colors.blueAccent),
            ),
            title: Text(shift?.title ?? "شفت استثنائي", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            subtitle: Text(
              "$dateStr • ${place?.name ?? ''}\n${isAbsent ? 'السبب: ${log.absenceReason ?? 'بدون سبب'}' : 'ساعات: ${log.hoursWorked}'}",
              style: TextStyle(color: Colors.grey[400], fontSize: 12),
            ),
            trailing: Text(
              "${log.totalEarnings.toStringAsFixed(1)} ج.م",
              style: TextStyle(color: isAbsent ? Colors.redAccent : const Color(0xFF34D399), fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        );
      }
    );
  }

  Widget _buildPlacesRow() {
    print("[DEBUG HOMEPAGE] _buildPlacesRow called.");
    return BlocBuilder<PlacesCubit, PlacesState>(
      builder: (context, state) {
        print("[DEBUG HOMEPAGE] _buildPlacesRow BlocBuilder state: ${state.places.length} places, isLoading: ${state.isLoading}");
        if (state.isLoading) return const SizedBox.shrink();
        
        final places = state.places;
        
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "أماكن العمل والتقارير",
              style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  // Add button to manage places
                  _buildPlaceItem(
                    name: "إدارة الأماكن",
                    color: Colors.grey.withOpacity(0.3),
                    icon: Icons.add,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const PlacesPage()),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // List of actual places
                  ...places.map((place) {
                    return Padding(
                      padding: const EdgeInsets.only(left: 12.0),
                      child: _buildPlaceItem(
                        name: place.name,
                        color: Color(place.colorValue),
                        labelLetter: place.name.isNotEmpty ? place.name[0] : 'P',
                        onTap: () async {
                          final placesCubit = context.read<PlacesCubit>();
                          final workLogCubit = context.read<WorkLogCubit>();
                          await Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => PlaceDashboardPage(place: place)),
                          );
                          // Refresh data when coming back in case place settings changed
                          placesCubit.loadPlaces();
                          workLogCubit.loadLogs();
                        },
                      ),
                    );
                  }),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildPlaceItem({
    required String name,
    required Color color,
    IconData? icon,
    String? labelLetter,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 85,
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white10),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: color,
              child: icon != null 
                ? Icon(icon, color: Colors.white, size: 20)
                : Text(
                    labelLetter ?? '',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
            ),
            const SizedBox(height: 6),
            Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
