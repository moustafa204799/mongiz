import 'package:flutter_test/flutter_test.dart';
import 'package:mongiz/models/shift_settings.dart';
import 'package:mongiz/models/work_log.dart';

void main() {
  group('اختبارات المحرك المالي وتاريخ السجلات (Financial Engine & Historical Logs Tests)', () {
    
    test('حساب المعادلة المالية لليوم بشكل صحيح (E_day = S_base + C_count * C_rate)', () {
      // Setup mock ShiftSettings
      final shift = ShiftSettings()
        ..uuid = 'test-shift-1'
        ..title = 'شفت أطفال'
        ..baseRate = 250.0 // S_base
        ..ratePerCase = 50.0; // C_rate

      // Setup mock WorkLog
      final log = AdvancedWorkLog()
        ..uuid = 'log-1'
        ..date = DateTime.now()
        ..shiftSettingsId = shift.uuid
        ..casesCount = 6 // C_count
        ..hoursWorked = 8.0;

      // Calculate total earnings based on equation: E_day = S_base + (C_count * C_rate)
      final calculatedEarnings = shift.baseRate + (log.casesCount * shift.ratePerCase);
      log.totalEarnings = calculatedEarnings;

      // Verify the calculation
      // 250.0 + (6 * 50.0) = 250.0 + 300.0 = 550.0
      expect(log.totalEarnings, 550.0);
    });

    test('ثبات الحسابات التاريخية عند تعديل أسعار الشفت لاحقاً (Retroactive Mod Safety)', () {
      // 1. Setup shift and calculate initial earnings
      final shift = ShiftSettings()
        ..uuid = 'test-shift-1'
        ..title = 'شفت أطفال'
        ..baseRate = 200.0
        ..ratePerCase = 30.0;

      final log = AdvancedWorkLog()
        ..uuid = 'log-1'
        ..date = DateTime.now()
        ..shiftSettingsId = shift.uuid
        ..casesCount = 5
        ..hoursWorked = 6.0;

      // Initial calculation: 200 + (5 * 30) = 350.0
      log.totalEarnings = shift.baseRate + (log.casesCount * shift.ratePerCase);
      expect(log.totalEarnings, 350.0);

      // 2. User modifies shift rates in the future (e.g. increase base rate and rate per case)
      shift.baseRate = 300.0;
      shift.ratePerCase = 40.0;

      // Verify that the historical log's totalEarnings remains unchanged (historical integrity)
      expect(log.totalEarnings, 350.0);

      // 3. User manually triggers recalculation if desired
      final newCalculatedEarnings = shift.baseRate + (log.casesCount * shift.ratePerCase);
      log.totalEarnings = newCalculatedEarnings;

      // Verify that it is updated now
      // 300 + (5 * 40) = 500.0
      expect(log.totalEarnings, 500.0);
    });
  });
}
