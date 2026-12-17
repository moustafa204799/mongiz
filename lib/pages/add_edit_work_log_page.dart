import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' as intl;
import 'package:uuid/uuid.dart';
import '../cubits/work_log_cubit.dart';
import '../cubits/shift_cubit.dart';
import '../cubits/places/places_cubit.dart';
import '../models/work_log.dart';
import '../models/shift_settings.dart';
import '../services/calendar_service.dart';

class AddEditWorkLogPage extends StatefulWidget {
  final AdvancedWorkLog? workLog;
  final String? initialPlaceId;
  final WorkLogStatus? initialStatus;
  final DateTime? initialDate;

  const AddEditWorkLogPage({super.key, this.workLog, this.initialPlaceId, this.initialStatus, this.initialDate});

  @override
  State<AddEditWorkLogPage> createState() => _AddEditWorkLogPageState();
}

class _AddEditWorkLogPageState extends State<AddEditWorkLogPage> {
  final _formKey = GlobalKey<FormState>();
  final intl.DateFormat _dateFormatter = intl.DateFormat('yyyy/MM/dd');

  late DateTime _selectedDate;
  String? _selectedPlaceId;
  String? _selectedShiftUuid;
  late int _casesCount;
  late double _hoursWorked;
  late String _notes;
  double _customEarningsPreview = 0.0;
  bool _isEdit = false;
  late WorkLogStatus _status;

  final _casesController = TextEditingController();
  final _hoursController = TextEditingController();
  final _notesController = TextEditingController();
  final _absenceReasonController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _isEdit = widget.workLog != null;

    if (_isEdit) {
      final log = widget.workLog!;
      _selectedDate = log.date;
      _selectedShiftUuid = log.shiftSettingsId;
      _casesCount = log.casesCount;
      _hoursWorked = log.hoursWorked;
      _notes = log.notes ?? "";
      _customEarningsPreview = log.totalEarnings;
      _status = log.status;
      _absenceReasonController.text = log.absenceReason ?? "";

      _casesController.text = _casesCount.toString();
      _hoursController.text = _hoursWorked.toString();
      _notesController.text = _notes;

      // Find the placeId from the shift if possible
      final shiftState = context.read<ShiftCubit>().state;
      if (_selectedShiftUuid != null) {
        final shift = shiftState.shifts.where((s) => s.uuid == _selectedShiftUuid).firstOrNull;
        if (shift != null) {
          _selectedPlaceId = shift.placeId;
        }
      }
    } else {
      _selectedDate = widget.initialDate ?? DateTime.now();
      _selectedPlaceId = widget.initialPlaceId;
      
      final places = context.read<PlacesCubit>().state.places;
      if (_selectedPlaceId == null && places.isNotEmpty) {
        _selectedPlaceId = places.first.uuid;
      }
      
      final shifts = context.read<ShiftCubit>().state.shifts;
      final placeShifts = shifts.where((s) => s.placeId == _selectedPlaceId).toList();
      if (placeShifts.isNotEmpty) {
        _selectedShiftUuid = placeShifts.first.uuid;
      }

      _casesCount = 0;
      _hoursWorked = 8.0;
      _notes = "";
      _status = widget.initialStatus ?? WorkLogStatus.attended;
      _absenceReasonController.text = "";

      _casesController.text = "";
      _hoursController.text = "8.0";
      _notesController.text = "";
    }
    
    // Automatically recalculate on init if editing
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _calculatePreview(context.read<ShiftCubit>().state.shifts);
    });
  }

  @override
  void dispose() {
    _casesController.dispose();
    _hoursController.dispose();
    _notesController.dispose();
    _absenceReasonController.dispose();
    super.dispose();
  }

  void _calculatePreview(List<ShiftSettings> shifts) {
    if (_selectedShiftUuid == null) {
      setState(() => _customEarningsPreview = 0.0);
      return;
    }

    final shift = shifts.firstWhere((s) => s.uuid == _selectedShiftUuid, orElse: () => ShiftSettings()..baseRate = 0..ratePerCase = 0);

    setState(() {
      switch (shift.calculationMethod) {
        case CalculationMethod.fixed:
          _customEarningsPreview = shift.baseRate;
          break;
        case CalculationMethod.perHour:
          _customEarningsPreview = _hoursWorked * shift.baseRate;
          break;
        case CalculationMethod.perCase:
          _customEarningsPreview = shift.baseRate + (_casesCount * shift.ratePerCase);
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E293B),
        elevation: 0,
        title: Text(_isEdit ? "تعديل سجل العمل" : "إضافة شفت استثنائي"),
      ),
      body: BlocBuilder<PlacesCubit, PlacesState>(
        builder: (context, placesState) {
          return BlocBuilder<ShiftCubit, ShiftState>(
            builder: (context, shiftState) {
              final places = placesState.places;
              final allShifts = shiftState.shifts;
              
              final availableShifts = allShifts.where((s) => s.placeId == _selectedPlaceId).toList();

              return Form(
                key: _formKey,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDatePickerCard(),
                      const SizedBox(height: 16),
                      
                      _buildCardWrapper(
                        child: DropdownButtonFormField<String>(
                          value: _selectedPlaceId,
                          style: const TextStyle(color: Colors.white, fontFamily: 'Cairo'),
                          dropdownColor: const Color(0xFF1E293B),
                          decoration: const InputDecoration(labelText: "مكان العمل", border: InputBorder.none),
                          items: places.map((p) => DropdownMenuItem(value: p.uuid, child: Text(p.name))).toList(),
                          onChanged: (val) {
                            setState(() {
                              _selectedPlaceId = val;
                              _selectedShiftUuid = null; // Reset shift when place changes
                            });
                            _calculatePreview(allShifts);
                          },
                          validator: (v) => v == null ? "مطلوب" : null,
                        ),
                      ),
                      const SizedBox(height: 16),
                      
                      if (_selectedPlaceId != null)
                        _buildCardWrapper(
                          child: DropdownButtonFormField<String>(
                            value: _selectedShiftUuid,
                            style: const TextStyle(color: Colors.white, fontFamily: 'Cairo'),
                            dropdownColor: const Color(0xFF1E293B),
                            decoration: const InputDecoration(labelText: "الشفت المخصص", border: InputBorder.none),
                            items: availableShifts.map((s) => DropdownMenuItem(value: s.uuid, child: Text(s.title))).toList(),
                            onChanged: (val) {
                              setState(() => _selectedShiftUuid = val);
                              _calculatePreview(allShifts);
                            },
                            validator: (v) => v == null ? "مطلوب" : null,
                          ),
                        ),
                      if (_selectedPlaceId != null) const SizedBox(height: 16),

                      _buildCardWrapper(
                        child: DropdownButtonFormField<WorkLogStatus>(
                          value: _status,
                          style: const TextStyle(color: Colors.white, fontFamily: 'Cairo'),
                          dropdownColor: const Color(0xFF1E293B),
                          decoration: const InputDecoration(labelText: "حالة اليوم", border: InputBorder.none),
                          items: const [
                            DropdownMenuItem(value: WorkLogStatus.attended, child: Text("حضور")),
                            DropdownMenuItem(value: WorkLogStatus.exceptional, child: Text("شفت استثنائي")),
                            DropdownMenuItem(value: WorkLogStatus.absent, child: Text("غياب")),
                          ],
                          onChanged: (val) {
                            if (val != null) {
                              setState(() {
                                _status = val;
                              });
                            }
                          },
                        ),
                      ),
                      const SizedBox(height: 16),

                      if (_status != WorkLogStatus.absent) ...[
                        Row(
                          children: [
                            Expanded(child: _buildCasesInput(allShifts)),
                            const SizedBox(width: 16),
                            Expanded(child: _buildHoursInput(allShifts)),
                          ],
                        ),
                        const SizedBox(height: 16),
                        _buildEarningsPreviewCard(),
                        const SizedBox(height: 25),
                      ] else ...[
                        _buildAbsenceReasonCard(),
                        const SizedBox(height: 25),
                      ],

                      _buildNotesCard(),
                      const SizedBox(height: 30),

                      _buildSaveButton(),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              );
            },
          );
        }
      ),
    );
  }

  Widget _buildCardWrapper({required Widget child}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white10),
      ),
      child: child,
    );
  }

  Widget _buildDatePickerCard() {
    return _buildCardWrapper(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("تاريخ العمل", style: TextStyle(color: Colors.white70, fontSize: 13)),
              const SizedBox(height: 4),
              Text(_dateFormatter.format(_selectedDate), style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          ElevatedButton.icon(
            onPressed: () async {
              final date = await showDatePicker(
                context: context,
                initialDate: _selectedDate,
                firstDate: DateTime(2020),
                lastDate: DateTime(2035),
              );
              if (date != null) setState(() => _selectedDate = date);
            },
            icon: const Icon(Icons.calendar_today, size: 16),
            label: const Text("تغيير التاريخ"),
          ),
        ],
      ),
    );
  }

  Widget _buildCasesInput(List<ShiftSettings> shifts) {
    return _buildCardWrapper(
      child: TextFormField(
        controller: _casesController,
        style: const TextStyle(color: Colors.white),
        keyboardType: TextInputType.number,
        decoration: const InputDecoration(labelText: "عدد الحالات", border: InputBorder.none),
        onChanged: (val) {
          setState(() => _casesCount = int.tryParse(val) ?? 0);
          _calculatePreview(shifts);
        },
      ),
    );
  }

  Widget _buildHoursInput(List<ShiftSettings> shifts) {
    return _buildCardWrapper(
      child: TextFormField(
        controller: _hoursController,
        style: const TextStyle(color: Colors.white),
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: const InputDecoration(labelText: "ساعات العمل", border: InputBorder.none),
        onChanged: (val) {
          setState(() => _hoursWorked = double.tryParse(val) ?? 0.0);
          _calculatePreview(shifts);
        },
      ),
    );
  }

  Widget _buildNotesCard() {
    return _buildCardWrapper(
      child: TextFormField(
        controller: _notesController,
        style: const TextStyle(color: Colors.white),
        maxLines: 2,
        decoration: const InputDecoration(labelText: "ملاحظات", border: InputBorder.none),
        onChanged: (val) => setState(() => _notes = val),
      ),
    );
  }

  Widget _buildEarningsPreviewCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0x4C10B981), width: 1.5),
      ),
      child: Column(
        children: [
          const Text("معاينة الأرباح", style: TextStyle(color: Color(0xFF10B981), fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(
            "${_customEarningsPreview.toStringAsFixed(2)} ج.م",
            style: const TextStyle(color: Color(0xFF34D399), fontSize: 28, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildAbsenceReasonCard() {
    return _buildCardWrapper(
      child: TextFormField(
        controller: _absenceReasonController,
        style: const TextStyle(color: Colors.white),
        decoration: const InputDecoration(labelText: "سبب الغياب (اختياري)", border: InputBorder.none),
      ),
    );
  }

  Widget _buildSaveButton() {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: () async {
          if (_formKey.currentState!.validate()) {
            final holidayCheck = CalendarService().isDatePublicHoliday(_selectedDate);
            final log = widget.workLog ?? (AdvancedWorkLog()
              ..uuid = const Uuid().v4());
            
            log.date = _selectedDate;
            log.shiftSettingsId = _selectedShiftUuid;
            log.notes = _notes.trim().isEmpty ? null : _notes.trim();
            log.isPublicHoliday = holidayCheck.key;
            log.holidayName = holidayCheck.value;

            // Handle log data based on status
            log.status = _status;
            if (_status == WorkLogStatus.absent) {
              log.casesCount = 0;
              log.hoursWorked = 0.0;
              log.totalEarnings = 0.0;
              log.absenceReason = _absenceReasonController.text.trim().isEmpty 
                  ? null 
                  : _absenceReasonController.text.trim();
            } else {
              log.casesCount = _casesCount;
              log.hoursWorked = _hoursWorked;
              log.totalEarnings = _customEarningsPreview;
              log.absenceReason = null;
            }

            await context.read<WorkLogCubit>().addWorkLog(log);
            if (!mounted) return;
            Navigator.pop(context, true);
          }
        },
        style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF10B981)),
        child: const Text("حفظ", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
      ),
    );
  }
}
