import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import '../models/shift_settings.dart';
import '../services/database_service.dart';

// States
class ShiftState {
  final List<ShiftSettings> shifts;
  final bool isLoading;
  final String? errorMessage;

  ShiftState({
    required this.shifts,
    this.isLoading = false,
    this.errorMessage,
  });

  ShiftState copyWith({
    List<ShiftSettings>? shifts,
    bool? isLoading,
    String? errorMessage,
  }) {
    return ShiftState(
      shifts: shifts ?? this.shifts,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

// Cubit
class ShiftCubit extends Cubit<ShiftState> {
  final DatabaseService _dbService = DatabaseService();
  final Uuid _uuidGen = const Uuid();

  ShiftCubit() : super(ShiftState(shifts: []));

  Future<void> loadShifts() async {
    emit(state.copyWith(isLoading: true));
    try {
      final shifts = await _dbService.getShifts();
      emit(ShiftState(shifts: shifts, isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: "حدث خطأ أثناء تحميل الشفتات: $e"));
    }
  }

  Future<void> addShift({
    required String placeId,
    required String title,
    required double baseRate,
    required double ratePerCase,
    required CalculationMethod calculationMethod,
    required List<int> scheduledDays,
    double defaultHours = 8.0,
  }) async {
    emit(state.copyWith(isLoading: true));
    try {
      final newShift = ShiftSettings()
        ..uuid = _uuidGen.v4()
        ..placeId = placeId
        ..title = title
        ..baseRate = baseRate
        ..ratePerCase = ratePerCase
        ..calculationMethod = calculationMethod
        ..scheduledDays = scheduledDays
        ..defaultHours = defaultHours;

      await _dbService.saveShift(newShift);
      await loadShifts();
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: "حدث خطأ أثناء إضافة الشفت: $e"));
    }
  }

  Future<void> updateShift(ShiftSettings shift) async {
    emit(state.copyWith(isLoading: true));
    try {
      await _dbService.saveShift(shift);
      await loadShifts();
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: "حدث خطأ أثناء تحديث الشفت: $e"));
    }
  }

  Future<void> deleteShift(String uuid) async {
    emit(state.copyWith(isLoading: true));
    try {
      await _dbService.deleteShift(uuid);
      await loadShifts();
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: "حدث خطأ أثناء حذف الشفت: $e"));
    }
  }
}
