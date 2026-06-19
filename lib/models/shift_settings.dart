import 'package:isar/isar.dart';

part 'shift_settings.g.dart';

enum CalculationMethod {
  fixed,
  perHour,
  perCase
}

@collection
class ShiftSettings {
  Id id = Isar.autoIncrement;

  @Index(unique: true)
  late String uuid;

  late String placeId; // Reference to Place.uuid

  late String title; // Usually shift name like "Morning Shift", "Shift A"

  late double baseRate;

  late double ratePerCase;

  // The method used to calculate earnings
  @enumerated
  CalculationMethod calculationMethod = CalculationMethod.perHour;

  // 1 = Monday, 7 = Sunday
  List<int> scheduledDays = []; 

  // Default hours assigned for this shift (used when importing all-day events from calendar or creating defaults)
  double defaultHours = 8.0;
}
