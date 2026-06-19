import 'dart:convert';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'database_service.dart';
import '../models/place.dart';
import '../models/shift_settings.dart';
import '../models/work_log.dart';

class BackupService {
  final DatabaseService _db = DatabaseService();

  // Export database data to a JSON file and open share dialog
  Future<void> exportBackup(String placeNameForFile) async {
    final places = await _db.getPlaces();
    final shifts = await _db.getShifts();
    final logs = await _db.getWorkLogs();

    final backupData = {
      'version': 1,
      'exportedAt': DateTime.now().toIso8601String(),
      'places': places.map((p) => {
        'uuid': p.uuid,
        'name': p.name,
        'colorValue': p.colorValue,
      }).toList(),
      'shifts': shifts.map((s) => {
        'uuid': s.uuid,
        'placeId': s.placeId,
        'title': s.title,
        'baseRate': s.baseRate,
        'ratePerCase': s.ratePerCase,
        'defaultHours': s.defaultHours,
        'scheduledDays': s.scheduledDays,
        'calculationMethod': s.calculationMethod.index,
      }).toList(),
      'work_logs': logs.map((l) => {
        'uuid': l.uuid,
        'date': l.date.toIso8601String(),
        'shiftSettingsId': l.shiftSettingsId,
        'status': l.status.index,
        'casesCount': l.casesCount,
        'hoursWorked': l.hoursWorked,
        'totalEarnings': l.totalEarnings,
        'notes': l.notes,
        'absenceReason': l.absenceReason,
        'isPublicHoliday': l.isPublicHoliday,
        'holidayName': l.holidayName,
        'googleEventId': l.googleEventId,
      }).toList(),
    };

    final jsonStr = jsonEncode(backupData);
    final tempDir = await getTemporaryDirectory();
    final cleanPlaceName = placeNameForFile.replaceAll(RegExp(r'[^\w\s\u0600-\u06FF]'), '_').trim();
    final fileName = 'munjiz_backup_${cleanPlaceName.isEmpty ? "all" : cleanPlaceName}_${DateTime.now().millisecondsSinceEpoch}.json';
    final file = File('${tempDir.path}/$fileName');
    
    await file.writeAsString(jsonStr);
    await Share.shareXFiles([XFile(file.path)], text: 'نسخة احتياطية لتطبيق مُنجِز 📱');
  }

  // Import JSON backup file via FilePicker
  Future<bool> importBackup() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['json'],
    );

    if (result == null || result.files.single.path == null) {
      return false; // User cancelled
    }

    final file = File(result.files.single.path!);
    final jsonStr = await file.readAsString();
    final Map<String, dynamic> data = jsonDecode(jsonStr);

    if (data['version'] != 1) {
      throw Exception("نسخة احتياطية غير متوافقة أو تالفة");
    }

    // Clear existing database
    await _db.clearAllData();

    // Restore Places
    final placesList = data['places'] as List;
    for (final pMap in placesList) {
      final p = Place()
        ..uuid = pMap['uuid']
        ..name = pMap['name']
        ..colorValue = pMap['colorValue'];
      await _db.savePlace(p);
    }

    // Restore Shifts
    final shiftsList = data['shifts'] as List;
    for (final sMap in shiftsList) {
      final s = ShiftSettings()
        ..uuid = sMap['uuid']
        ..placeId = sMap['placeId']
        ..title = sMap['title']
        ..baseRate = (sMap['baseRate'] as num).toDouble()
        ..ratePerCase = (sMap['ratePerCase'] as num).toDouble()
        ..defaultHours = (sMap['defaultHours'] as num).toDouble()
        ..scheduledDays = List<int>.from(sMap['scheduledDays'])
        ..calculationMethod = CalculationMethod.values[sMap['calculationMethod']];
      await _db.saveShift(s);
    }

    // Restore Work Logs
    final logsList = data['work_logs'] as List;
    for (final lMap in logsList) {
      final l = AdvancedWorkLog()
        ..uuid = lMap['uuid']
        ..date = DateTime.parse(lMap['date'])
        ..shiftSettingsId = lMap['shiftSettingsId']
        ..status = WorkLogStatus.values[lMap['status']]
        ..casesCount = lMap['casesCount'] as int
        ..hoursWorked = (lMap['hoursWorked'] as num).toDouble()
        ..totalEarnings = (lMap['totalEarnings'] as num).toDouble()
        ..notes = lMap['notes']
        ..absenceReason = lMap['absenceReason']
        ..isPublicHoliday = lMap['isPublicHoliday'] as bool
        ..holidayName = lMap['holidayName']
        ..googleEventId = lMap['googleEventId'];
      await _db.saveWorkLog(l);
    }

    return true;
  }
}
