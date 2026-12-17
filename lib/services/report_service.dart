import 'dart:typed_data';
import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:intl/intl.dart' as intl;
import '../models/work_log.dart';
import '../models/shift_settings.dart';
import 'database_service.dart';

class ReportService {
  final DatabaseService _dbService = DatabaseService();
  final intl.DateFormat _dateFormatter = intl.DateFormat('yyyy-MM-dd');

  // Singleton
  static final ReportService _instance = ReportService._internal();
  factory ReportService() => _instance;
  ReportService._internal();

  // Helper to load Cairo font
  Future<pw.Font> _loadFont() async {
    final fontData = await rootBundle.load("assets/fonts/Cairo-Regular.ttf");
    return pw.Font.ttf(fontData);
  }

  // Helper to load Cairo Bold if available, else fallback to regular
  Future<pw.Font> _loadBoldFont() async {
    try {
      final fontData = await rootBundle.load("assets/fonts/Cairo-Bold.ttf");
      return pw.Font.ttf(fontData);
    } catch (_) {
      // Fallback to regular Cairo
      final fontData = await rootBundle.load("assets/fonts/Cairo-Regular.ttf");
      return pw.Font.ttf(fontData);
    }
  }

  // Helper to format currency
  String _formatCurrency(double amount) {
    return "${amount.toStringAsFixed(2)} ج.م";
  }

  // --- PDF REPORT GENERATOR ---
  Future<Uint8List> generatePdfReport({
    required List<AdvancedWorkLog> logs,
    required String placeName,
    required bool showSummary,
    required bool showShiftDetails,
    required bool showCasesStats,
    required bool showNotes,
    required bool showHolidayOverlap,
    required bool showTotalCases,
    bool showHeader = true,
    bool showFooter = true,
  }) async {
    final pdf = pw.Document();
    final cairoFont = await _loadFont();
    final cairoBold = await _loadBoldFont();

    // Fetch shift titles for lookup
    final shifts = await _dbService.getShifts();
    final Map<String, ShiftSettings> shiftMap = {
      for (var s in shifts) s.uuid: s
    };

    // Calculate totals
    double totalIncome = 0;
    int holidayCount = 0;
    int totalVisits = 0;
    int totalCases = 0;

    for (final log in logs) {
      totalIncome += log.totalEarnings;
      totalCases += log.casesCount;
      if (log.isPublicHoliday) {
        holidayCount++;
      }
      if (log.status == WorkLogStatus.attended || log.status == WorkLogStatus.exceptional) {
        totalVisits++;
      }
    }

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        theme: pw.ThemeData.withFont(
          base: cairoFont,
          bold: cairoBold,
        ),
        build: (context) {
          return [
            // Title Header (RTL)
            pw.Directionality(
              textDirection: pw.TextDirection.rtl,
              child: pw.Center(
                child: pw.Column(
                  children: [
                    pw.Text(
                      "تطبيق مُنجِز للمالية والإنتاجية",
                      style: pw.TextStyle(font: cairoBold, fontSize: 24, color: PdfColors.blue900),
                    ),
                    pw.Text(
                      "تقرير مستحقات وسجلات العمل التاريخية",
                      style: pw.TextStyle(font: cairoFont, fontSize: 16, color: PdfColors.grey700),
                    ),
                    pw.SizedBox(height: 5),
                    pw.Text(
                      "مكان العمل: $placeName",
                      style: pw.TextStyle(font: cairoBold, fontSize: 14, color: PdfColors.blue800),
                    ),
                    pw.SizedBox(height: 10),
                    pw.Divider(thickness: 2, color: PdfColors.blue900),
                    pw.SizedBox(height: 15),
                  ],
                ),
              ),
            ),

            // 1. General Financial Summary Section
            if (showSummary) ...[
              pw.Directionality(
                textDirection: pw.TextDirection.rtl,
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      "أولاً: الملخص المالي",
                      style: pw.TextStyle(font: cairoBold, fontSize: 16, color: PdfColors.blue800),
                    ),
                    pw.SizedBox(height: 10),
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.start,
                      children: [
                        _buildSummaryCard("إجمالي المبلغ", _formatCurrency(totalIncome), cairoBold, cairoFont, PdfColors.blue100),
                      ],
                    ),
                    pw.SizedBox(height: 20),
                  ],
                ),
              ),
            ],

            // 2. Visits & Cases Summary
            if (showShiftDetails || showTotalCases) ...[
              pw.Directionality(
                textDirection: pw.TextDirection.rtl,
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      "ثانياً: إحصائيات العمل والزيارات",
                      style: pw.TextStyle(font: cairoBold, fontSize: 16, color: PdfColors.blue800),
                    ),
                    pw.SizedBox(height: 10),
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.start,
                      children: [
                        if (showShiftDetails) ...[
                          _buildSummaryCard("إجمالي عدد الزيارات", "$totalVisits زيارة", cairoBold, cairoFont, PdfColors.grey100),
                          pw.SizedBox(width: 10),
                        ],
                        if (showTotalCases)
                          _buildSummaryCard("إجمالي عدد الحالات", "$totalCases حالة", cairoBold, cairoFont, PdfColors.grey100),
                      ],
                    ),
                    pw.SizedBox(height: 20),
                  ],
                ),
              ),
            ],

            // 3. Holidays overlap
            if (showHolidayOverlap && holidayCount > 0) ...[
              pw.Directionality(
                textDirection: pw.TextDirection.rtl,
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Container(
                      padding: const pw.EdgeInsets.all(8),
                      decoration: const pw.BoxDecoration(
                        color: PdfColors.amber100,
                        borderRadius: pw.BorderRadius.all(pw.Radius.circular(4)),
                      ),
                      child: pw.Row(
                        children: [
                          pw.Text(
                            "تنبيه العطلات الرسمية: تم العمل خلال عدد ($holidayCount) يوم عطلة رسمية بالدولة.",
                            style: pw.TextStyle(font: cairoBold, fontSize: 11, color: PdfColors.amber900),
                          ),
                        ],
                      ),
                    ),
                    pw.SizedBox(height: 20),
                  ],
                ),
              ),
            ],

            // 4. Daily Shift Details (Table)
            if (showCasesStats) ...[
              pw.Directionality(
                textDirection: pw.TextDirection.rtl,
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      "ثالثاً: عدد الحالات أثناء الزيارة مع التاريخ",
                      style: pw.TextStyle(font: cairoBold, fontSize: 16, color: PdfColors.blue800),
                    ),
                    pw.SizedBox(height: 10),
                    pw.Table(
                      border: pw.TableBorder.all(color: PdfColors.grey400, width: 0.5),
                      columnWidths: {
                        0: const pw.FlexColumnWidth(2.5), // Date
                        1: const pw.FlexColumnWidth(2.5), // Shift
                        2: const pw.FlexColumnWidth(2), // Cases count during visit
                        if (showNotes) 3: const pw.FlexColumnWidth(3.5), // Notes
                      },
                      children: [
                        // Header Row
                        pw.TableRow(
                          decoration: const pw.BoxDecoration(color: PdfColors.blue900),
                          children: [
                            _buildTableHeaderCell("التاريخ", cairoBold),
                            _buildTableHeaderCell("نوع الشفت", cairoBold),
                            _buildTableHeaderCell("عدد الحالات", cairoBold),
                            if (showNotes) _buildTableHeaderCell("الملاحظات", cairoBold),
                          ],
                        ),
                        // Data Rows
                        for (final log in logs)
                          pw.TableRow(
                            decoration: pw.BoxDecoration(
                              color: log.isPublicHoliday ? PdfColors.amber50 : null,
                            ),
                            children: [
                              _buildTableCell(_dateFormatter.format(log.date) + (log.isPublicHoliday ? "\n(${log.holidayName})" : ""), cairoFont),
                              _buildTableCell(
                                log.shiftSettingsId != null && shiftMap.containsKey(log.shiftSettingsId)
                                    ? shiftMap[log.shiftSettingsId!]!.title
                                    : "غير محدد",
                                cairoFont,
                              ),
                              _buildTableCell(log.casesCount.toString(), cairoFont),
                              if (showNotes) _buildTableCell(log.notes ?? "", cairoFont),
                            ],
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ];
        },
      ),
    );

    return pdf.save();
  }

  // PDF Layout Helpers
  pw.Widget _buildSummaryCard(String label, String value, pw.Font bold, pw.Font regular, PdfColor bgColor) {
    return pw.Container(
      width: 150,
      padding: const pw.EdgeInsets.all(10),
      decoration: pw.BoxDecoration(
        color: bgColor,
        borderRadius: const pw.BorderRadius.all(pw.Radius.circular(6)),
        border: pw.Border.all(color: PdfColors.grey300, width: 0.5),
      ),
      child: pw.Column(
        children: [
          pw.Text(
            label,
            style: pw.TextStyle(font: regular, fontSize: 10, color: PdfColors.grey800),
            textAlign: pw.TextAlign.center,
          ),
          pw.SizedBox(height: 5),
          pw.Text(
            value,
            style: pw.TextStyle(font: bold, fontSize: 14, color: PdfColors.blue900),
            textAlign: pw.TextAlign.center,
          ),
        ],
      ),
    );
  }

  pw.Widget _buildTableHeaderCell(String text, pw.Font font) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(6),
      child: pw.Text(
        text,
        style: pw.TextStyle(font: font, fontSize: 10, color: PdfColors.white),
        textAlign: pw.TextAlign.center,
      ),
    );
  }

  pw.Widget _buildTableCell(String text, pw.Font font) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(6),
      child: pw.Text(
        text,
        style: pw.TextStyle(font: font, fontSize: 10, color: PdfColors.black),
        textAlign: pw.TextAlign.center,
      ),
    );
  }

  // --- SMART TEXT DIGEST FOR WHATSAPP ---
  Future<String> generateWhatsAppDigest({
    required List<AdvancedWorkLog> logs,
    required String placeName,
    required bool showSummary,
    required bool showShiftDetails,
    required bool showCasesStats,
    required bool showNotes,
    required bool showHolidayOverlap,
    required bool showTotalCases,
    bool showHeader = true,
    bool showFooter = true,
  }) async {
    // Fetch shift titles
    final shifts = await _dbService.getShifts();
    final Map<String, ShiftSettings> shiftMap = {
      for (var s in shifts) s.uuid: s
    };

    final buffer = StringBuffer();
    if (showHeader) {
      buffer.writeln("*📊 تقرير مستحقات العمل وسجلات الإنتاجية (مُنجِز)*");
      buffer.writeln("*مكان العمل:* $placeName");
      buffer.writeln("ــــــــــــــــــــــــــــــــــــــــــــــــــــ");
    }

    // Totals
    double totalIncome = 0;
    int holidayCount = 0;
    int totalVisits = 0;
    int totalCases = 0;
    final List<AdvancedWorkLog> holidayWorkedLogs = [];

    for (final log in logs) {
      totalIncome += log.totalEarnings;
      totalCases += log.casesCount;
      if (log.isPublicHoliday) {
        holidayCount++;
        holidayWorkedLogs.add(log);
      }
      if (log.status == WorkLogStatus.attended || log.status == WorkLogStatus.exceptional) {
        totalVisits++;
      }
    }

    // 1. General Summary
    if (showSummary) {
      buffer.writeln("*💵 الملخص المالي:*");
      buffer.writeln("• *إجمالي المبلغ:* ${_formatCurrency(totalIncome)}");
      buffer.writeln();
    }

    // 2. Visits & Cases Summary
    if (showShiftDetails || showTotalCases) {
      buffer.writeln("*📌 إحصائيات العمل والزيارات:*");
      if (showShiftDetails) {
        buffer.writeln("• *إجمالي عدد الزيارات:* $totalVisits زيارة");
      }
      if (showTotalCases) {
        buffer.writeln("• *إجمالي عدد الحالات:* $totalCases حالة");
      }
      buffer.writeln();
    }

    // 3. Holidays Overlap
    if (showHolidayOverlap && holidayCount > 0) {
      buffer.writeln("*⚠️ أيام العطلات الرسمية التي تم العمل بها:*");
      for (final log in holidayWorkedLogs) {
        buffer.writeln("• ${_dateFormatter.format(log.date)}: *${log.holidayName ?? 'عطلة رسمية'}*");
      }
      buffer.writeln();
    }

    // 4. Daily Details (Cases during visits)
    if (showCasesStats) {
      buffer.writeln("*📅 عدد الحالات أثناء الزيارة مع التاريخ:*");
      for (final log in logs) {
        final dateStr = _dateFormatter.format(log.date);
        final shiftTitle = log.shiftSettingsId != null && shiftMap.containsKey(log.shiftSettingsId)
            ? shiftMap[log.shiftSettingsId!]!.title
            : "غير محدد";
        
        buffer.writeln("• *$dateStr* | $shiftTitle | 👥 ${log.casesCount}ح");
        if (showNotes && log.notes != null && log.notes!.isNotEmpty) {
          buffer.writeln("   _ملاحظة: ${log.notes}_");
        }
      }
      buffer.writeln();
    }

    if (showFooter) {
      buffer.writeln("تم التوليد تلقائياً بواسطة تطبيق *مُنجِز* 📱");
    }
    return buffer.toString();
  }

  // --- CSV REPORT GENERATOR ---
  Future<String> generateCsvReport({
    required List<AdvancedWorkLog> logs,
    required String placeName,
    required bool showNotes,
  }) async {
    // Fetch shift titles
    final shifts = await _dbService.getShifts();
    final Map<String, ShiftSettings> shiftMap = {
      for (var s in shifts) s.uuid: s
    };

    final buffer = StringBuffer();
    // UTF-8 BOM for Excel Arabic encoding support
    buffer.write('\uFEFF');
    
    // Metadata Header
    buffer.writeln("مكان العمل,$placeName");
    buffer.writeln();
    
    // Headers
    buffer.writeln("التاريخ,نوع الشفت,عدد الحالات,عطلة رسمية,اسم العطلة${showNotes ? ',الملاحظات' : ''}");

    for (final log in logs) {
      final dateStr = _dateFormatter.format(log.date);
      final shiftTitle = log.shiftSettingsId != null && shiftMap.containsKey(log.shiftSettingsId)
          ? shiftMap[log.shiftSettingsId!]!.title
          : "غير محدد";
      final holidayStatus = log.isPublicHoliday ? "نعم" : "لا";
      final holidayName = log.holidayName ?? "";
      final notes = showNotes ? (log.notes?.replaceAll(",", " ") ?? "") : "";

      buffer.write("$dateStr,$shiftTitle,${log.casesCount},$holidayStatus,$holidayName");
      if (showNotes) {
        buffer.write(",$notes");
      }
      buffer.writeln();
    }

    return buffer.toString();
  }
}
