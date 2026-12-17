import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' as intl;
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import '../cubits/work_log_cubit.dart';
import '../cubits/shift_cubit.dart';
import '../cubits/places/places_cubit.dart';
import '../models/work_log.dart';
import '../models/shift_settings.dart';
import '../models/place.dart';
import '../services/calendar_service.dart';
import 'add_edit_work_log_page.dart';
import 'reports_page.dart';
import 'shift_settings_page.dart';

class PlaceDashboardPage extends StatefulWidget {
  final Place place;

  const PlaceDashboardPage({super.key, required this.place});

  @override
  State<PlaceDashboardPage> createState() => _PlaceDashboardPageState();
}

class _PlaceDashboardPageState extends State<PlaceDashboardPage> {
  final intl.DateFormat _dayFormatter = intl.DateFormat('EEEE, d MMMM', 'ar');
  final intl.DateFormat _monthNameFormatter = intl.DateFormat('MMMM yyyy', 'ar');

  @override
  void initState() {
    super.initState();
    context.read<PlacesCubit>().loadPlaces();
    context.read<ShiftCubit>().loadShifts();
    context.read<WorkLogCubit>().loadLogs();
  }

  // Helper to calculate expected monthly wage for the current month, excluding public holidays
  double _calculateExpectedMonthlyWage(List<ShiftSettings> placeShifts) {
    double expected = 0.0;
    final calendarService = CalendarService();
    final now = DateTime.now();
    final daysCount = DateTime(now.year, now.month + 1, 0).day; // last day of current month

    for (int day = 1; day <= daysCount; day++) {
      final date = DateTime(now.year, now.month, day);
      final holidayCheck = calendarService.isDatePublicHoliday(date);
      if (holidayCheck.key) {
        continue; // Skip public holidays
      }

      final weekday = date.weekday; // 1 = Monday, 7 = Sunday
      for (final shift in placeShifts) {
        if (shift.scheduledDays.contains(weekday)) {
          switch (shift.calculationMethod) {
            case CalculationMethod.fixed:
              expected += shift.baseRate;
              break;
            case CalculationMethod.perHour:
              expected += shift.defaultHours * shift.baseRate;
              break;
            case CalculationMethod.perCase:
              expected += shift.baseRate;
              break;
          }
        }
      }
    }
    return expected;
  }

  void _showEditPlaceDialog(BuildContext context, Place place) {
    final nameController = TextEditingController(text: place.name);
    Color selectedColor = Color(place.colorValue);
    final cubit = context.read<PlacesCubit>();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              backgroundColor: const Color(0xFF1E293B),
              title: const Text('تعديل المكان', style: TextStyle(color: Colors.white, fontFamily: 'Cairo')),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: nameController,
                      style: const TextStyle(color: Colors.white, fontFamily: 'Cairo'),
                      decoration: const InputDecoration(
                        labelText: 'اسم المكان',
                        labelStyle: TextStyle(color: Colors.white70),
                        enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.white24)),
                        focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.blueAccent)),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text('اختر لوناً مميزاً للمكان:', style: TextStyle(color: Colors.white70, fontFamily: 'Cairo')),
                    const SizedBox(height: 8),
                    BlockPicker(
                      pickerColor: selectedColor,
                      onColorChanged: (color) {
                        setState(() {
                          selectedColor = color;
                        });
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('إلغاء', style: TextStyle(color: Colors.white70, fontFamily: 'Cairo')),
                ),
                ElevatedButton(
                  onPressed: () {
                    final name = nameController.text.trim();
                    if (name.isEmpty) return;
                    cubit.updatePlace(place, name, selectedColor.value);
                    Navigator.pop(dialogContext);
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent),
                  child: const Text('حفظ', style: TextStyle(color: Colors.white, fontFamily: 'Cairo')),
                ),
              ],
            );
          }
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PlacesCubit, PlacesState>(
      builder: (context, placesState) {
        // Retrieve fresh place details in case it was updated
        final currentPlace = placesState.places.firstWhere(
          (p) => p.uuid == widget.place.uuid,
          orElse: () => widget.place,
        );
        final placeColor = Color(currentPlace.colorValue);

        return Scaffold(
          backgroundColor: const Color(0xFF0F172A),
          appBar: AppBar(
            backgroundColor: const Color(0xFF1E293B),
            elevation: 0,
            title: Text(
              currentPlace.name,
              style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
            ),
            actions: [
              IconButton(
                icon: Icon(Icons.edit, color: placeColor),
                onPressed: () => _showEditPlaceDialog(context, currentPlace),
                tooltip: "تعديل إعدادات المكان",
              ),
            ],
          ),
          body: BlocBuilder<ShiftCubit, ShiftState>(
            builder: (context, shiftState) {
              return BlocBuilder<WorkLogCubit, WorkLogState>(
                builder: (context, logState) {
                  if (shiftState.isLoading || logState.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  // 1. Get shifts related to this place
                  final placeShifts = shiftState.shifts.where((s) => s.placeId == currentPlace.uuid).toList();
                  final placeShiftUuids = placeShifts.map((s) => s.uuid).toSet();

                  // 2. Filter logs for this place's shifts in the current month
                  final now = DateTime.now();
                  final currentMonthLogs = logState.logs.where((log) {
                    return log.shiftSettingsId != null &&
                        placeShiftUuids.contains(log.shiftSettingsId) &&
                        log.date.year == now.year &&
                        log.date.month == now.month;
                  }).toList();

                  // 3. Filter ALL logs for this place's shifts for listing/settlement
                  final allPlaceLogs = logState.logs.where((log) {
                    return log.shiftSettingsId != null && placeShiftUuids.contains(log.shiftSettingsId);
                  }).toList();

                  // 4. Financial Calculations
                  final double actualEarnings = currentMonthLogs.fold(0.0, (sum, log) => sum + log.totalEarnings);
                  final double expectedMonthly = _calculateExpectedMonthlyWage(placeShifts);

                  return RefreshIndicator(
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
                          _buildFinancialSummaryCard(placeColor, actualEarnings, expectedMonthly, allPlaceLogs, placeShifts),
                          const SizedBox(height: 20),
                          _buildQuickActions(context, currentPlace),
                          const SizedBox(height: 25),
                          const Text(
                            "سجل أيام العمل السابقة",
                            style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 10),
                          _buildLogsList(allPlaceLogs, placeShifts),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        );
      },
    );
  }

  void _showMonthCalendarDialog(
    BuildContext context,
    List<AdvancedWorkLog> allPlaceLogs,
    List<ShiftSettings> placeShifts,
    Color placeColor,
  ) {
    DateTime displayedMonth = DateTime.now();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setState) {
            final monthNameFormatter = intl.DateFormat('MMMM yyyy', 'ar');
            final dayNameFormatter = intl.DateFormat('d', 'ar');
            
            final year = displayedMonth.year;
            final month = displayedMonth.month;
            
            // Days in month
            final daysCount = DateTime(year, month + 1, 0).day;
            final firstDay = DateTime(year, month, 1);
            
            // Weekday offset relative to Saturday (1=Mon, 5=Fri, 6=Sat, 7=Sun)
            // Sat=0, Sun=1, Mon=2, Tue=3, Wed=4, Thu=5, Fri=6
            final offset = (firstDay.weekday - 6 + 7) % 7;
            
            // Filter logs for this month
            final monthLogs = allPlaceLogs.where((log) =>
                log.date.year == year && log.date.month == month).toList();
                
            // Stats
            int attendedDaysCount = 0;
            int absentDaysCount = 0;
            
            // Map day to status
            final Map<int, WorkLogStatus> dayStatusMap = {};
            for (final log in monthLogs) {
              final day = log.date.day;
              dayStatusMap[day] = log.status;
            }
            
            // Count stats based on map/logs
            for (final status in dayStatusMap.values) {
              if (status == WorkLogStatus.attended || status == WorkLogStatus.exceptional) {
                attendedDaysCount++;
              } else if (status == WorkLogStatus.absent) {
                absentDaysCount++;
              }
            }
            
            // Holidays and Fridays in this month
            final calendarService = CalendarService();
            List<MapEntry<DateTime, String>> holidaysInMonth = [];
            int totalHolidaysAndFridaysCount = 0;
            for (int d = 1; d <= daysCount; d++) {
              final dt = DateTime(year, month, d);
              final hc = calendarService.isDatePublicHoliday(dt);
              final isFriday = dt.weekday == DateTime.friday;
              
              if (hc.key) {
                holidaysInMonth.add(MapEntry(dt, hc.value ?? "عطلة رسمية"));
              }
              if (isFriday || hc.key) {
                totalHolidaysAndFridaysCount++;
              }
            }
            
            const weekDays = ['السبت', 'الأحد', 'الاثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة'];

            return Dialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              backgroundColor: const Color(0xFF1E293B),
              child: SingleChildScrollView(
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.95,
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Header: Month Selection
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.chevron_left, color: Colors.white),
                            onPressed: () {
                              setState(() {
                                displayedMonth = DateTime(year, month + 1);
                              });
                            },
                          ),
                          Text(
                            monthNameFormatter.format(displayedMonth),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Cairo',
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.chevron_right, color: Colors.white),
                            onPressed: () {
                              setState(() {
                                displayedMonth = DateTime(year, month - 1);
                              });
                            },
                          ),
                        ],
                      ),
                      const Divider(color: Colors.white10),
                      const SizedBox(height: 8),
                      
                      // Weekday headers
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: weekDays.map((day) {
                          final isFridayHeader = day == 'الجمعة';
                          return Expanded(
                            child: Center(
                              child: Text(
                                day,
                                style: TextStyle(
                                  color: isFridayHeader ? Colors.redAccent : Colors.white70,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                  fontFamily: 'Cairo',
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 8),
                      
                      // Grid of days
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: daysCount + offset,
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 7,
                          mainAxisSpacing: 4,
                          crossAxisSpacing: 4,
                          childAspectRatio: 1.0,
                        ),
                        itemBuilder: (context, index) {
                          if (index < offset) {
                            return const SizedBox.shrink();
                          }
                          
                          final day = index - offset + 1;
                          final date = DateTime(year, month, day);
                          final isFriday = date.weekday == DateTime.friday;
                          
                          // Check holiday
                          final holidayCheck = calendarService.isDatePublicHoliday(date);
                          final isHoliday = holidayCheck.key;
                          final holidayName = holidayCheck.value;
                          
                          // Check log status
                          final status = dayStatusMap[day];
                          
                          // Styling
                          Color textColor = Colors.white;
                          BoxDecoration cellDecoration = BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: Colors.white.withOpacity(0.03),
                          );
                          
                          if (isFriday) {
                            textColor = Colors.redAccent;
                            cellDecoration = cellDecoration.copyWith(
                              color: Colors.redAccent.withOpacity(0.08),
                            );
                          }
                          
                          if (isHoliday) {
                            textColor = Colors.amberAccent;
                            cellDecoration = cellDecoration.copyWith(
                              border: Border.all(color: Colors.amberAccent.withOpacity(0.6), width: 1.5),
                              color: Colors.amberAccent.withOpacity(0.08),
                            );
                          }
                          
                          Widget? statusIndicator;
                          if (status != null) {
                            if (status == WorkLogStatus.attended || status == WorkLogStatus.exceptional) {
                              statusIndicator = const Positioned(
                                bottom: 2,
                                child: Icon(Icons.check_circle, color: Colors.green, size: 10),
                              );
                              cellDecoration = cellDecoration.copyWith(
                                color: Colors.green.withOpacity(0.12),
                              );
                            } else if (status == WorkLogStatus.absent) {
                              statusIndicator = const Positioned(
                                bottom: 2,
                                child: Icon(Icons.cancel, color: Colors.redAccent, size: 10),
                              );
                              cellDecoration = cellDecoration.copyWith(
                                color: Colors.redAccent.withOpacity(0.12),
                              );
                            }
                          }
                          
                          return Tooltip(
                            message: isHoliday ? (holidayName ?? "عطلة رسمية") : "",
                            child: InkWell(
                              onTap: () {
                                final dayLogs = monthLogs.where((l) => l.date.day == day).toList();
                                _showDayDetailsDialog(
                                  context,
                                  date,
                                  dayLogs,
                                  placeShifts,
                                  isHoliday ? holidayName : null,
                                );
                              },
                              borderRadius: BorderRadius.circular(8),
                              child: Container(
                                decoration: cellDecoration,
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          dayNameFormatter.format(date),
                                          style: TextStyle(
                                            color: textColor,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 14,
                                            fontFamily: 'Cairo',
                                          ),
                                        ),
                                        if (isHoliday)
                                          const Icon(Icons.star, color: Colors.amberAccent, size: 8),
                                      ],
                                    ),
                                    if (statusIndicator != null) statusIndicator,
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      const Divider(color: Colors.white10),
                      const SizedBox(height: 8),
                      
                      // Summaries Section
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildStatColumn("أيام الحضور", attendedDaysCount, Colors.green),
                          _buildStatColumn("أيام الغياب", absentDaysCount, Colors.redAccent),
                          _buildStatColumn("أيام الإجازات", totalHolidaysAndFridaysCount, Colors.amberAccent),
                        ],
                      ),
                      const SizedBox(height: 8),
                      
                      // Holidays list of the month if any
                      if (holidaysInMonth.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        const Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            "العطلات الرسمية هذا الشهر:",
                            style: TextStyle(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.bold, fontFamily: 'Cairo'),
                          ),
                        ),
                        const SizedBox(height: 4),
                        SizedBox(
                          height: 40,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: holidaysInMonth.length,
                            itemBuilder: (context, index) {
                              final h = holidaysInMonth[index];
                              return Container(
                                margin: const EdgeInsets.only(left: 8),
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: Colors.amberAccent.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(color: Colors.amberAccent.withOpacity(0.3)),
                                ),
                                child: Center(
                                  child: Text(
                                    "${h.key.day}: ${h.value}",
                                    style: const TextStyle(color: Colors.amberAccent, fontSize: 10, fontFamily: 'Cairo'),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                      
                      const SizedBox(height: 16),
                      TextButton(
                        onPressed: () => Navigator.pop(dialogContext),
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.white70,
                        ),
                        child: const Text('إغلاق', style: TextStyle(fontFamily: 'Cairo')),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildStatColumn(String title, int count, Color color) {
    return Column(
      children: [
        Text(
          title,
          style: const TextStyle(color: Colors.white60, fontSize: 11, fontFamily: 'Cairo'),
        ),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: color.withOpacity(0.12),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            "$count يوماً",
            style: TextStyle(color: color, fontSize: 14, fontWeight: FontWeight.bold, fontFamily: 'Cairo'),
          ),
        ),
      ],
    );
  }

  Widget _buildFinancialSummaryCard(
    Color placeColor,
    double actual,
    double expected,
    List<AdvancedWorkLog> allPlaceLogs,
    List<ShiftSettings> placeShifts,
  ) {
    final now = DateTime.now();
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF1E293B),
            placeColor.withOpacity(0.15),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: placeColor.withOpacity(0.3), width: 1.5),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _showMonthCalendarDialog(context, allPlaceLogs, placeShifts, placeColor),
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "ملخص شهر ${_monthNameFormatter.format(now)}",
                      style: const TextStyle(color: Colors.white70, fontSize: 14, fontWeight: FontWeight.bold),
                    ),
                    Icon(Icons.monetization_on, color: placeColor),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("المُحصّل الفعلي حتى اليوم", style: TextStyle(color: Colors.white60, fontSize: 12)),
                          const SizedBox(height: 4),
                          Text(
                            "${actual.toStringAsFixed(2)} ج.م",
                            style: const TextStyle(color: Color(0xFF34D399), fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                    Container(width: 1.5, height: 40, color: Colors.white10),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("المتوقع نهاية الشهر", style: TextStyle(color: Colors.white60, fontSize: 12)),
                          const SizedBox(height: 4),
                          Text(
                            "${expected.toStringAsFixed(2)} ج.م",
                            style: const TextStyle(color: Colors.amberAccent, fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  "* تم احتساب المتوقع بناءً على أيام العمل المجدولة في الشفتات الرسمية مع استبعاد العطلات الرسمية للدولة. (اضغط للتفاصيل)",
                  style: TextStyle(color: Colors.grey[500], fontSize: 11, fontStyle: FontStyle.italic),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context, Place place) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("أدوات التحكم السريع", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 2.2,
          children: [
            _buildActionCard(
              icon: Icons.add_circle_outline,
              label: "تسجيل شفت يدوي",
              color: Colors.blueAccent,
              onTap: () async {
                final value = await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => AddEditWorkLogPage(initialPlaceId: place.uuid)),
                );
                if (value == true && context.mounted) {
                  context.read<WorkLogCubit>().loadLogs();
                }
              },
            ),
            _buildActionCard(
              icon: Icons.bar_chart,
              label: "تقارير هذا المكان",
              color: const Color(0xFF10B981),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ReportsPage(initialPlaceId: place.uuid)),
                );
              },
            ),
            _buildActionCard(
              icon: Icons.access_time,
              label: "إعدادات شفتات المكان",
              color: Colors.orangeAccent,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ShiftSettingsPage()),
                ).then((_) {
                  if (context.mounted) {
                    context.read<ShiftCubit>().loadShifts();
                    context.read<WorkLogCubit>().loadLogs();
                  }
                });
              },
            ),
            _buildActionCard(
              icon: Icons.color_lens_outlined,
              label: "تغيير اسم ولون المكان",
              color: Colors.purpleAccent,
              onTap: () => _showEditPlaceDialog(context, place),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionCard({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Material(
      color: const Color(0xFF1E293B),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white10),
          ),
          child: Row(
            children: [
              Icon(icon, color: color, size: 28),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLogsList(List<AdvancedWorkLog> logs, List<ShiftSettings> shifts) {
    if (logs.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Center(
          child: Text(
            "لا توجد سجلات عمل سابقة لهذا المكان بعد.",
            style: TextStyle(color: Colors.white60),
          ),
        ),
      );
    }

    final shiftMap = {for (var s in shifts) s.uuid: s};

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: logs.length,
      itemBuilder: (context, index) {
        final log = logs[index];
        final shift = log.shiftSettingsId != null ? shiftMap[log.shiftSettingsId!] : null;
        return _buildLogCard(log, shift);
      },
    );
  }

  Widget _buildLogCard(AdvancedWorkLog log, ShiftSettings? shift) {
    final dateStr = _dayFormatter.format(log.date);
    final isAbsent = log.status == WorkLogStatus.absent;

    Color statusColor = Colors.green;
    String statusText = "حضور";
    if (isAbsent) {
      statusColor = Colors.redAccent;
      statusText = "غياب";
    } else if (log.status == WorkLogStatus.exceptional) {
      statusColor = Colors.blueAccent;
      statusText = "استثنائي";
    }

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
          final val = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddEditWorkLogPage(workLog: log)),
          );
          if (val == true && mounted) {
            context.read<WorkLogCubit>().loadLogs();
          }
        },
        leading: CircleAvatar(
          backgroundColor: statusColor.withOpacity(0.15),
          child: Icon(
            isAbsent ? Icons.person_off : (log.status == WorkLogStatus.exceptional ? Icons.add_circle : Icons.check_circle),
            color: statusColor,
          ),
        ),
        title: Row(
          children: [
            Text(shift?.title ?? "شفت استثنائي", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                statusText,
                style: TextStyle(color: statusColor, fontSize: 10, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(dateStr, style: TextStyle(color: Colors.grey[400], fontSize: 12)),
            if (isAbsent) ...[
              const SizedBox(height: 2),
              Text(
                "سبب الغياب: ${log.absenceReason ?? 'بدون سبب مدون'}",
                style: const TextStyle(color: Colors.redAccent, fontSize: 11),
              ),
            ] else ...[
              const SizedBox(height: 2),
              Text(
                "ساعات: ${log.hoursWorked.toStringAsFixed(1)} • الحالات: ${log.casesCount}",
                style: TextStyle(color: Colors.grey[500], fontSize: 11),
              ),
            ]
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "${log.totalEarnings.toStringAsFixed(1)} ج.م",
              style: TextStyle(
                color: isAbsent ? Colors.redAccent : const Color(0xFF34D399),
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 8),
            IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.redAccent, size: 20),
              tooltip: 'حذف السجل',
              onPressed: () async {
                final confirmed = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    backgroundColor: const Color(0xFF1E293B),
                    title: const Text('حذف سجل اليوم', style: TextStyle(color: Colors.white, fontFamily: 'Cairo')),
                    content: const Text(
                      'هل أنت متأكد من حذف هذا السجل؟',
                      style: TextStyle(color: Colors.white70, fontFamily: 'Cairo'),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx, false),
                        child: const Text('إلغاء'),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
                        onPressed: () => Navigator.pop(ctx, true),
                        child: const Text('حذف', style: TextStyle(color: Colors.white)),
                      ),
                    ],
                  ),
                );
                if (confirmed == true && context.mounted) {
                  await context.read<WorkLogCubit>().deleteWorkLog(log.uuid);
                }
              },
            ),
            const Icon(Icons.chevron_left, color: Colors.white30, size: 20),
          ],
        ),
      ),
    );
  }

  void _showDayDetailsDialog(
    BuildContext context,
    DateTime date,
    List<AdvancedWorkLog> dayLogs,
    List<ShiftSettings> placeShifts,
    String? holidayName,
  ) {
    final dateTitle = _dayFormatter.format(date);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1E293B),
        title: Text(dateTitle, style: const TextStyle(color: Colors.white, fontFamily: 'Cairo', fontSize: 16)),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (holidayName != null) ...[
                Container(
                  padding: const EdgeInsets.all(8),
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    color: Colors.amberAccent.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text('عطلة رسمية: $holidayName', style: const TextStyle(color: Colors.amberAccent, fontFamily: 'Cairo', fontSize: 13)),
                ),
              ],
              if (dayLogs.isEmpty)
                const Text('لا توجد سجلات عمل في هذا اليوم.', style: TextStyle(color: Colors.white70, fontFamily: 'Cairo'))
              else
                ...dayLogs.map((log) {
                  final shift = placeShifts.where((s) => s.uuid == log.shiftSettingsId).firstOrNull;
                  final statusLabel = log.status == WorkLogStatus.absent
                      ? 'غياب'
                      : (log.status == WorkLogStatus.exceptional ? 'شفت استثنائي' : 'حضور');
                  return Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0F172A),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${shift?.title ?? 'شفت'} ($statusLabel)',
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontFamily: 'Cairo'),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'الحالات: ${log.casesCount} | الساعات: ${log.hoursWorked.toStringAsFixed(1)} | الدخل: ${log.totalEarnings.toStringAsFixed(1)} ج.م',
                          style: const TextStyle(color: Colors.white70, fontSize: 12, fontFamily: 'Cairo'),
                        ),
                        if (log.notes != null && log.notes!.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text('ملاحظات: ${log.notes}', style: const TextStyle(color: Colors.white54, fontSize: 12, fontFamily: 'Cairo')),
                          ),
                      ],
                    ),
                  );
                }),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('إغلاق'),
          ),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent),
            icon: const Icon(Icons.add, color: Colors.white, size: 18),
            label: const Text('إضافة شفت استثنائي', style: TextStyle(color: Colors.white, fontFamily: 'Cairo')),
            onPressed: () async {
              Navigator.pop(ctx);
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AddEditWorkLogPage(
                    initialDate: date,
                    initialStatus: WorkLogStatus.exceptional,
                  ),
                ),
              );
              if (context.mounted) {
                context.read<WorkLogCubit>().loadLogs();
              }
            },
          ),
        ],
      ),
    );
  }
}
