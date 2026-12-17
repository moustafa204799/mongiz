import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import '../models/place.dart';
import '../models/shift_settings.dart';
import '../models/work_log.dart';

class DatabaseService {
  late Isar _isar;
  bool _isInitialized = false;

  // Singleton instance
  static final DatabaseService _instance = DatabaseService._internal();
  factory DatabaseService() => _instance;
  DatabaseService._internal();

  Future<void> init() async {
    if (_isInitialized) return;
    final dir = await getApplicationDocumentsDirectory();
    _isar = await Isar.open(
      [PlaceSchema, ShiftSettingsSchema, AdvancedWorkLogSchema],
      directory: dir.path,
    );
    _isInitialized = true;
  }

  // --- Place CRUD ---
  Future<List<Place>> getPlaces() async {
    await init();
    return _isar.places.where().findAll();
  }

  Future<Place?> getPlaceByUuid(String uuid) async {
    await init();
    return _isar.places.filter().uuidEqualTo(uuid).findFirst();
  }

  Future<void> savePlace(Place place) async {
    await init();
    await _isar.writeTxn(() async {
      await _isar.places.put(place);
    });
  }

  Future<void> deletePlace(String uuid) async {
    await init();
    await _isar.writeTxn(() async {
      final place = await _isar.places.filter().uuidEqualTo(uuid).findFirst();
      if (place != null) {
        // Also cascade delete or nullify shifts related to this place?
        // Let's just nullify for now to prevent breaking historical logs
        // But ShiftSettings require placeId. So we delete the shifts, which nullifies work logs.
        final shifts = await _isar.shiftSettings.filter().placeIdEqualTo(uuid).findAll();
        for (final shift in shifts) {
          final logs = await _isar.advancedWorkLogs.filter().shiftSettingsIdEqualTo(shift.uuid).findAll();
          for (final log in logs) {
            log.shiftSettingsId = null;
            await _isar.advancedWorkLogs.put(log);
          }
          await _isar.shiftSettings.delete(shift.id);
        }
        await _isar.places.delete(place.id);
      }
    });
  }

  // --- ShiftSettings CRUD ---

  Future<List<ShiftSettings>> getShifts() async {
    await init();
    return _isar.shiftSettings.where().findAll();
  }

  Future<ShiftSettings?> getShiftByUuid(String uuid) async {
    await init();
    return _isar.shiftSettings.filter().uuidEqualTo(uuid).findFirst();
  }

  Future<void> saveShift(ShiftSettings shift) async {
    await init();
    await _isar.writeTxn(() async {
      await _isar.shiftSettings.put(shift);
    });
  }

  Future<void> deleteShift(String uuid) async {
    await init();
    await _isar.writeTxn(() async {
      // Find shift to delete
      final shift = await _isar.shiftSettings.filter().uuidEqualTo(uuid).findFirst();
      if (shift != null) {
        // Delete all work logs referencing this shift
        final logs = await _isar.advancedWorkLogs.filter().shiftSettingsIdEqualTo(uuid).findAll();
        for (final log in logs) {
          await _isar.advancedWorkLogs.delete(log.id);
        }
        // Delete shift
        await _isar.shiftSettings.delete(shift.id);
      }
    });
  }

  // --- AdvancedWorkLog CRUD ---

  Future<List<AdvancedWorkLog>> getWorkLogs() async {
    await init();
    return _isar.advancedWorkLogs.where().sortByDateDesc().findAll();
  }

  Future<List<AdvancedWorkLog>> getWorkLogsInDateRange(DateTime start, DateTime end) async {
    await init();
    final startOfDay = DateTime(start.year, start.month, start.day);
    final endOfDay = DateTime(end.year, end.month, end.day, 23, 59, 59, 999);
    return _isar.advancedWorkLogs
        .filter()
        .dateGreaterThan(startOfDay.subtract(const Duration(milliseconds: 1)))
        .and()
        .dateLessThan(endOfDay.add(const Duration(milliseconds: 1)))
        .sortByDateDesc()
        .findAll();
  }

  Future<AdvancedWorkLog?> getWorkLogByUuid(String uuid) async {
    await init();
    return _isar.advancedWorkLogs.filter().uuidEqualTo(uuid).findFirst();
  }

  Future<AdvancedWorkLog?> getWorkLogByGoogleEventId(String eventId) async {
    await init();
    return _isar.advancedWorkLogs.filter().googleEventIdEqualTo(eventId).findFirst();
  }

  Future<void> saveWorkLog(AdvancedWorkLog log) async {
    await init();
    
    // Financial calculation at the moment of saving
    if (log.status == WorkLogStatus.absent) {
      log.totalEarnings = 0.0;
    } else if (log.shiftSettingsId != null) {
      final shift = await getShiftByUuid(log.shiftSettingsId!);
      if (shift != null) {
        switch (shift.calculationMethod) {
          case CalculationMethod.fixed:
            log.totalEarnings = shift.baseRate;
            break;
          case CalculationMethod.perHour:
            log.totalEarnings = log.hoursWorked * shift.baseRate;
            break;
          case CalculationMethod.perCase:
            log.totalEarnings = shift.baseRate + (log.casesCount * shift.ratePerCase);
            break;
        }
      } else {
        log.totalEarnings = log.totalEarnings;
      }
    }

    await _isar.writeTxn(() async {
      await _isar.advancedWorkLogs.put(log);
    });
  }

  Future<void> deleteWorkLog(String uuid) async {
    await init();
    await _isar.writeTxn(() async {
      final log = await _isar.advancedWorkLogs.filter().uuidEqualTo(uuid).findFirst();
      if (log != null) {
        await _isar.advancedWorkLogs.delete(log.id);
      }
    });
  }

  Future<void> clearAllData() async {
    await init();
    await _isar.writeTxn(() async {
      await _isar.places.clear();
      await _isar.shiftSettings.clear();
      await _isar.advancedWorkLogs.clear();
    });
  }
}
