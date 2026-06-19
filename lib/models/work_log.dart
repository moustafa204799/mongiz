import 'package:isar/isar.dart';

part 'work_log.g.dart';

enum WorkLogStatus {
  attended,
  absent,
  exceptional
}

@collection
class AdvancedWorkLog {
  Id id = Isar.autoIncrement;

  @Index(unique: true)
  late String uuid;

  late DateTime date;

  String? shiftSettingsId; // Stores the uuid of ShiftSettings

  @enumerated
  WorkLogStatus status = WorkLogStatus.attended;

  late int casesCount;

  late double hoursWorked;

  late double totalEarnings;

  String? notes;

  String? absenceReason; // Mandatory if status == absent

  late bool isPublicHoliday;

  String? holidayName;

  String? googleEventId; // To avoid duplicates during sync
}
