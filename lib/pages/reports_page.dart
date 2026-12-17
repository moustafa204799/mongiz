import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' as intl;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../cubits/work_log_cubit.dart';
import '../cubits/places/places_cubit.dart';
import '../cubits/shift_cubit.dart';
import '../services/report_service.dart';
import '../models/work_log.dart';
import '../models/place.dart';

class ReportsPage extends StatefulWidget {
  final String? initialPlaceId;
  const ReportsPage({super.key, this.initialPlaceId});

  @override
  State<ReportsPage> createState() => _ReportsPageState();
}

class _ReportsPageState extends State<ReportsPage> {
  final ReportService _reportService = ReportService();
  final intl.DateFormat _dateFormatter = intl.DateFormat('yyyy/MM/dd');

  late DateTime _startDate;
  late DateTime _endDate;
  String? _selectedPlaceId; // Null means All Places

  // Customizable report options
  bool _showSummary = true;
  bool _showShiftDetails = true;
  bool _showCasesStats = true;
  bool _showNotes = true;
  bool _showTotalCases = true;
  bool _showHeader = true;
  bool _showFooter = true;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _startDate = DateTime(now.year, now.month, 1);
    _endDate = DateTime(now.year, now.month, now.day);
    _selectedPlaceId = widget.initialPlaceId;
    
    context.read<PlacesCubit>().loadPlaces();
    _loadLogs();
  }

  void _loadLogs() {
    context.read<WorkLogCubit>().loadLogs(start: _startDate, end: _endDate);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E293B),
        elevation: 0,
        title: const Text("التقارير المخصصة والإنتاجية", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
      body: BlocBuilder<PlacesCubit, PlacesState>(
        builder: (context, placesState) {
          if (placesState.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (placesState.places.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24.0),
                child: Text(
                  "يرجى إضافة مكان عمل أولاً لتوليد التقارير.",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70, fontSize: 16, fontFamily: 'Cairo'),
                ),
              ),
            );
          }

          // Ensure a place is selected if there are places and _selectedPlaceId is not set or not valid
          if (_selectedPlaceId == null || !placesState.places.any((p) => p.uuid == _selectedPlaceId)) {
            _selectedPlaceId = placesState.places.first.uuid;
          }

          final selectedPlace = placesState.places.firstWhere((p) => p.uuid == _selectedPlaceId);

          return BlocBuilder<WorkLogCubit, WorkLogState>(
            builder: (context, state) {
              return SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildFilterCard(placesState.places),
                    const SizedBox(height: 16),
                    _buildCustomizationCard(),
                    const SizedBox(height: 16),
                    _buildProductivitySummary(state),
                    const SizedBox(height: 25),
                    _buildExportButtons(state, selectedPlace),
                    const SizedBox(height: 40),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildFilterCard(List<Place> places) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("فلاتر التقرير", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          
          DropdownButtonFormField<String>(
            value: _selectedPlaceId,
            dropdownColor: const Color(0xFF1E293B),
            style: const TextStyle(color: Colors.white, fontFamily: 'Cairo'),
            decoration: const InputDecoration(
              labelText: 'اختر المكان',
              labelStyle: TextStyle(color: Colors.white54),
              border: OutlineInputBorder(),
            ),
            items: places.map((p) => DropdownMenuItem(value: p.uuid, child: Text(p.name))).toList(),
            onChanged: (val) {
              setState(() {
                _selectedPlaceId = val;
              });
            },
          ),
          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: () async {
                    final date = await showDatePicker(
                      context: context,
                      initialDate: _startDate,
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2035),
                    );
                    if (date != null) {
                      setState(() => _startDate = date);
                      _loadLogs();
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                    decoration: BoxDecoration(color: const Color(0xFF0F172A), borderRadius: BorderRadius.circular(8)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("من تاريخ", style: TextStyle(color: Colors.white54, fontSize: 10)),
                        Text(_dateFormatter.format(_startDate), style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: InkWell(
                  onTap: () async {
                    final date = await showDatePicker(
                      context: context,
                      initialDate: _endDate,
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2035),
                    );
                    if (date != null) {
                      setState(() => _endDate = date);
                      _loadLogs();
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                    decoration: BoxDecoration(color: const Color(0xFF0F172A), borderRadius: BorderRadius.circular(8)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("إلى تاريخ", style: TextStyle(color: Colors.white54, fontSize: 10)),
                        Text(_dateFormatter.format(_endDate), style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text("اختصارات الفلترة السريعة:", style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildQuickFilterChip(
                label: "الشهر الحالي",
                onTap: () {
                  final now = DateTime.now();
                  setState(() {
                    _startDate = DateTime(now.year, now.month, 1);
                    _endDate = DateTime(now.year, now.month, now.day);
                  });
                  _loadLogs();
                },
              ),
              _buildQuickFilterChip(
                label: "الشهر الماضي",
                onTap: () {
                  final now = DateTime.now();
                  setState(() {
                    _startDate = DateTime(now.year, now.month - 1, 1);
                    _endDate = DateTime(now.year, now.month, 0); // last day of prev month
                  });
                  _loadLogs();
                },
              ),
              _buildQuickFilterChip(
                label: "آخر ٣ أشهر",
                onTap: () {
                  final now = DateTime.now();
                  setState(() {
                    _startDate = DateTime(now.year, now.month - 2, 1);
                    _endDate = DateTime(now.year, now.month, now.day);
                  });
                  _loadLogs();
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickFilterChip({required String label, required VoidCallback onTap}) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF0F172A),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
              side: const BorderSide(color: Colors.white10),
            ),
          ),
          onPressed: onTap,
          child: Text(
            label,
            style: const TextStyle(fontSize: 11, fontFamily: 'Cairo', fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  Widget _buildCustomizationCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("تخصيص أعمدة التقرير", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          _buildCheckboxTile("الملخص المالي (إجمالي المبلغ)", _showSummary, (v) => setState(() => _showSummary = v ?? true)),
          _buildCheckboxTile("إجمالي عدد الزيارات", _showShiftDetails, (v) => setState(() => _showShiftDetails = v ?? true)),
          _buildCheckboxTile("إجمالي عدد الحالات", _showTotalCases, (v) => setState(() => _showTotalCases = v ?? true)),
          _buildCheckboxTile("عدد الحالات أثناء الزيارة مع التاريخ", _showCasesStats, (v) => setState(() => _showCasesStats = v ?? true)),
          _buildCheckboxTile("الملاحظات", _showNotes, (v) => setState(() => _showNotes = v ?? true)),
          _buildCheckboxTile("عنوان التقرير واسم المكان", _showHeader, (v) => setState(() => _showHeader = v ?? true)),
          _buildCheckboxTile("تذييل التطبيق (تم التوليد بواسطة مُنجِز)", _showFooter, (v) => setState(() => _showFooter = v ?? true)),
        ],
      ),
    );
  }

  Widget _buildCheckboxTile(String title, bool val, ValueChanged<bool?> onChanged) {
    return CheckboxListTile(
      value: val,
      onChanged: onChanged,
      activeColor: Colors.blueAccent,
      checkColor: Colors.white,
      contentPadding: EdgeInsets.zero,
      title: Text(title, style: const TextStyle(color: Colors.white, fontSize: 14)),
      controlAffinity: ListTileControlAffinity.leading,
    );
  }

  List<AdvancedWorkLog> _getFilteredLogs(WorkLogState state) {
    if (_selectedPlaceId == null) return state.logs;
    
    final shiftState = context.read<ShiftCubit>().state;
    // Get all shifts for the selected place
    final placeShifts = shiftState.shifts.where((s) => s.placeId == _selectedPlaceId).map((s) => s.uuid).toSet();
    
    return state.logs.where((log) => log.shiftSettingsId != null && placeShifts.contains(log.shiftSettingsId)).toList();
  }

  Widget _buildProductivitySummary(WorkLogState state) {
    if (state.isLoading) return const Center(child: CircularProgressIndicator());

    final filteredLogs = _getFilteredLogs(state);
    
    int attendedDays = filteredLogs.where((l) => l.status == WorkLogStatus.attended || l.status == WorkLogStatus.exceptional).length;
    int absentDays = filteredLogs.where((l) => l.status == WorkLogStatus.absent).length;
    double actualEarnings = filteredLogs.fold(0.0, (sum, log) => sum + log.totalEarnings);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("إحصائيات الإنتاجية", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildStatItem("أيام الحضور", "$attendedDays", Colors.blueAccent),
              _buildStatItem("أيام الغياب", "$absentDays", Colors.redAccent),
            ],
          ),
          const Divider(color: Colors.white10, height: 32),
          Center(
            child: Column(
              children: [
                const Text("المُحصّل الفعلي للمكان المحدد", style: TextStyle(color: Colors.white70, fontSize: 13)),
                const SizedBox(height: 4),
                Text(
                  "${actualEarnings.toStringAsFixed(1)} ج.م",
                  style: const TextStyle(color: Color(0xFF34D399), fontWeight: FontWeight.bold, fontSize: 24),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(value, style: TextStyle(color: color, fontSize: 22, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
      ],
    );
  }

  Widget _buildExportButtons(WorkLogState state, Place selectedPlace) {
    final filteredLogs = _getFilteredLogs(state);
    final bool hasData = filteredLogs.isNotEmpty && !state.isLoading;

    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton.icon(
            onPressed: hasData ? () => _exportPdf(filteredLogs, selectedPlace) : null,
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent),
            icon: const Icon(Icons.picture_as_pdf, color: Colors.white),
            label: const Text("تصدير تقرير PDF", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton.icon(
            onPressed: hasData ? () => _shareWhatsAppDigest(filteredLogs, selectedPlace) : null,
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF25D366)),
            icon: const Icon(Icons.share, color: Colors.white),
            label: const Text("مشاركة عبر واتساب", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton.icon(
            onPressed: hasData ? () => _exportCsv(filteredLogs, selectedPlace) : null,
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF475569)),
            icon: const Icon(Icons.grid_on, color: Colors.white),
            label: const Text("تصدير جدول Excel CSV", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ),
      ],
    );
  }

  Future<void> _exportPdf(List<AdvancedWorkLog> logs, Place place) async {
    final scaffoldMessenger = ScaffoldMessenger.of(context);
    try {
      final pdfBytes = await _reportService.generatePdfReport(
        logs: logs,
        placeName: place.name,
        showSummary: _showSummary,
        showShiftDetails: _showShiftDetails,
        showCasesStats: _showCasesStats,
        showNotes: _showNotes,
        showHolidayOverlap: false,
        showTotalCases: _showTotalCases,
        showHeader: _showHeader,
        showFooter: _showFooter,
      );

      final tempDir = await getTemporaryDirectory();
      final String formattedDate = intl.DateFormat('yyyyMMdd').format(DateTime.now());
      final file = File('${tempDir.path}/Munjiz_Report_$formattedDate.pdf');
      await file.writeAsBytes(pdfBytes);

      await Share.shareXFiles([XFile(file.path, mimeType: 'application/pdf')], text: 'تقرير العمل');
    } catch (e) {
      scaffoldMessenger.showSnackBar(SnackBar(content: Text("فشل تصدير ملف PDF: $e")));
    }
  }

  Future<void> _shareWhatsAppDigest(List<AdvancedWorkLog> logs, Place place) async {
    final scaffoldMessenger = ScaffoldMessenger.of(context);
    try {
      final String digest = await _reportService.generateWhatsAppDigest(
        logs: logs,
        placeName: place.name,
        showSummary: _showSummary,
        showShiftDetails: _showShiftDetails,
        showCasesStats: _showCasesStats,
        showNotes: _showNotes,
        showHolidayOverlap: false,
        showTotalCases: _showTotalCases,
        showHeader: _showHeader,
        showFooter: _showFooter,
      );
      await Share.share(digest);
    } catch (e) {
      scaffoldMessenger.showSnackBar(SnackBar(content: Text("فشل المشاركة: $e")));
    }
  }

  Future<void> _exportCsv(List<AdvancedWorkLog> logs, Place place) async {
    final scaffoldMessenger = ScaffoldMessenger.of(context);
    try {
      final csvString = await _reportService.generateCsvReport(
        logs: logs,
        placeName: place.name,
        showNotes: _showNotes,
      );
      final tempDir = await getTemporaryDirectory();
      final String formattedDate = intl.DateFormat('yyyyMMdd').format(DateTime.now());
      final file = File('${tempDir.path}/Munjiz_Data_$formattedDate.csv');
      await file.writeAsString(csvString);

      await Share.shareXFiles([XFile(file.path, mimeType: 'text/csv')], text: 'بيانات العمل CSV');
    } catch (e) {
      scaffoldMessenger.showSnackBar(SnackBar(content: Text("فشل تصدير ملف CSV: $e")));
    }
  }
}
