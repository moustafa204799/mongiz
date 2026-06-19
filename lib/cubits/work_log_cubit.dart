import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/work_log.dart';
import '../services/database_service.dart';

// States
class WorkLogState {
  final List<AdvancedWorkLog> logs;
  final bool isLoading;
  final String? errorMessage;
  final DateTime? startDateFilter;
  final DateTime? endDateFilter;

  WorkLogState({
    required this.logs,
    this.isLoading = false,
    this.errorMessage,
    this.startDateFilter,
    this.endDateFilter,
  });

  WorkLogState copyWith({
    List<AdvancedWorkLog>? logs,
    bool? isLoading,
    String? errorMessage,
    DateTime? startDateFilter,
    DateTime? endDateFilter,
  }) {
    return WorkLogState(
      logs: logs ?? this.logs,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      startDateFilter: startDateFilter ?? this.startDateFilter,
      endDateFilter: endDateFilter ?? this.endDateFilter,
    );
  }
}

// Cubit
class WorkLogCubit extends Cubit<WorkLogState> {
  final DatabaseService _dbService = DatabaseService();

  WorkLogCubit() : super(WorkLogState(logs: []));

  Future<void> loadLogs({DateTime? start, DateTime? end}) async {
    emit(state.copyWith(isLoading: true, startDateFilter: start, endDateFilter: end));
    try {
      List<AdvancedWorkLog> logs;
      if (start != null && end != null) {
        logs = await _dbService.getWorkLogsInDateRange(start, end);
      } else {
        logs = await _dbService.getWorkLogs();
      }
      emit(WorkLogState(
        logs: logs,
        isLoading: false,
        startDateFilter: start,
        endDateFilter: end,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: "حدث خطأ أثناء تحميل سجلات العمل: $e",
      ));
    }
  }

  Future<void> addWorkLog(AdvancedWorkLog log) async {
    emit(state.copyWith(isLoading: true));
    try {
      await _dbService.saveWorkLog(log);
      await loadLogs(start: state.startDateFilter, end: state.endDateFilter);
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: "حدث خطأ أثناء إضافة سجل العمل: $e",
      ));
    }
  }

  Future<void> updateWorkLog(AdvancedWorkLog log) async {
    emit(state.copyWith(isLoading: true));
    try {
      await _dbService.saveWorkLog(log);
      await loadLogs(start: state.startDateFilter, end: state.endDateFilter);
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: "حدث خطأ أثناء تحديث سجل العمل: $e",
      ));
    }
  }

  Future<void> deleteWorkLog(String uuid) async {
    emit(state.copyWith(isLoading: true));
    try {
      await _dbService.deleteWorkLog(uuid);
      await loadLogs(start: state.startDateFilter, end: state.endDateFilter);
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: "حدث خطأ أثناء حذف سجل العمل: $e",
      ));
    }
  }

  // Trigger recalculation of earnings for a specific log using the current rates of its linked shift settings
  Future<void> recalculateEarnings(AdvancedWorkLog log) async {
    if (log.shiftSettingsId == null) return;
    
    emit(state.copyWith(isLoading: true));
    try {
      final shift = await _dbService.getShiftByUuid(log.shiftSettingsId!);
      if (shift != null) {
        log.totalEarnings = shift.baseRate + (log.casesCount * shift.ratePerCase);
        await _dbService.saveWorkLog(log);
        await loadLogs(start: state.startDateFilter, end: state.endDateFilter);
      } else {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: "تعذر العثور على إعدادات الشفت المرتبطة لإعادة الحساب.",
        ));
      }
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: "حدث خطأ أثناء إعادة حساب المستحقات: $e",
      ));
    }
  }
}
