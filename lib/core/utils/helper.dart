// lib/utils/prediction_input_helper.dart

import 'dart:math';

import '../../features/predictions/domain/entity/response_entity/prediction_chart_response_entity.dart';

class PredictionInputHelper {
  static double calculateBmi({
    required int heightCm,
    required double weightKg,
  }) {
    final heightM = heightCm / 100;
    return weightKg / (heightM * heightM);
  }

  static List<double> createDoubleDoseList({
    required int count,
    required double dose,
  }) {
    return List<double>.filled(count, dose);
  }

  // static List<int> createIntDoseList({
  //   required int count,
  //   required int dose,
  // }) {
  //   return List<int>.filled(7*count, dose);
  // }

  static int parseSexToInt(String sex) {
    return sex == "Male" ? 1 : 0;
  }

  /// @param startDate The date when patient started the medication
  /// @param startingDose The initial dose the patient started with (mg)
  /// @param currentDose The current dose the patient is taking (mg)
  /// @param currentDoseDurationWeeks How long the patient has been on current dose (weeks)
  /// @param medicationLogs List of medication logs from the API
  /// @param forecastPeriod Total forecast period in days (default 365)
  /// @returns List of doses for the entire forecast period
  static List<double> createDetailedDoseHistory({
    required DateTime startDate,
    required double startingDose,
    required double currentDose,
    required int currentDoseDurationWeeks,
    required List<dynamic> medicationData,
    required int forecastPeriod,
    required String currentDoseStartDate,
    required bool isRybelsus,
  }) {
    final currentDoseStartD = DateTime.parse(currentDoseStartDate);

    // Initialize the doses list with starting dose as default
    List<double> doses = List<double>.filled(forecastPeriod * 7, startingDose);

    // Process medication history data - split into before and after currentDoseStartDate
    List<MedicationRecord> medicationRecordsBefore = [];
    List<MedicationRecord> medicationRecordsAfter = [];

    // Convert medication data to structured records for easier processing
    for (var data in medicationData) {
      final date = DateTime.parse(data['date'] as String);

      // Parse medication data from each record
      for (var medication in data['medication_data']) {
        final bool taken = medication['taken'] as bool;
        final double dose = taken
            ? double.tryParse(
                    medication['dose'].toString().replaceAll(' mg', '')) ??
                startingDose
            : 0.0;

        final record = MedicationRecord(
          date: date,
          dose: dose,
          taken: taken,
        );

        // Split records based on currentDoseStartDate
        if (date.isBefore(currentDoseStartD)) {
          medicationRecordsBefore.add(record);
        } else {
          medicationRecordsAfter.add(record);
        }
      }
    }

    // Sort records by date
    medicationRecordsBefore.sort((a, b) => a.date.compareTo(b.date));
    medicationRecordsAfter.sort((a, b) => a.date.compareTo(b.date));

    // Calculate days since start for each date point
    int daysSinceStart(DateTime date) {
      return date.difference(startDate).inDays;
    }

    // Process records BEFORE currentDoseStartDate
    double lastValidDose = startingDose;
    DateTime? lastRecordDate;

    for (var record in medicationRecordsBefore) {
      final dayIndex = daysSinceStart(record.date);

      // Skip if the index is out of bounds or negative
      if (dayIndex < 0 || dayIndex >= doses.length) continue;

      // For untaken medications (dose=0), don't update lastValidDose
      if (record.taken) {
        lastValidDose = record.dose;
      }

      // Always set the specific day's dose
      doses[dayIndex] = record.taken ? record.dose : 0.0;

      // If there was a previous record, fill in the gap with the last valid dose
      if (lastRecordDate != null) {
        final lastDayIndex = daysSinceStart(lastRecordDate);

        // Fill the gap between last record and current record
        for (int i = lastDayIndex + 1; i < dayIndex; i++) {
          if (i >= 0 && i < doses.length) {
            doses[i] = lastValidDose;
          }
        }
      }

      lastRecordDate = record.date;
    }

    // Fill from last record to current dose start date with lastValidDose
    if (lastRecordDate != null) {
      final lastDayIndex = daysSinceStart(lastRecordDate);
      final currentDoseStartDayIndex = daysSinceStart(currentDoseStartD);

      for (int i = lastDayIndex + 1; i < currentDoseStartDayIndex; i++) {
        if (i >= 0 && i < doses.length) {
          doses[i] = lastValidDose;
        }
      }
    }

    // Fill from current dose start date to the end with current dose
    final currentDoseStartDayIndex = daysSinceStart(currentDoseStartD);
    for (int i = currentDoseStartDayIndex; i < doses.length; i++) {
      if (i >= 0) {
        doses[i] = currentDose;
      }
    }

    // Process records AFTER currentDoseStartDate
    // Only handle records where taken is false (set dose to 0)
    // Discard records where taken is true (keep current dose)
    for (var record in medicationRecordsAfter) {
      final dayIndex = daysSinceStart(record.date);

      // Skip if the index is out of bounds
      if (dayIndex < 0 || dayIndex >= doses.length) continue;

      // Only process records where medication was NOT taken
      if (!record.taken) {
        doses[dayIndex] = 0.0;
      }
      // For records where taken is true, we do nothing (keep current dose)
    }

    return doses;
  }
// Helper class to structure medication records

  static List<double> createWeeklyDoseHistoryOzempic({
    required DateTime startDate,
    required double startingDose,
    required double currentDose,
    required int currentDoseDurationWeeks,
    required String currentDoseStartDate,
  }) {
    final currentDoseStartD = DateTime.parse(currentDoseStartDate);

    // Initialize the doses list with starting dose as default for 52 weeks
    List<double> weeklyDoses = List<double>.filled(52, startingDose);

    // Calculate weeks since start for each date point
    int weeksSinceStart(DateTime date) {
      return date.difference(startDate).inDays ~/ 7;
    }

    // Calculate the week index when current dose started
    final currentDoseStartWeekIndex = weeksSinceStart(currentDoseStartD);

    // Fill from current dose start week to the end (week 52) with current dose
    for (int weekIndex = currentDoseStartWeekIndex;
        weekIndex < 52;
        weekIndex++) {
      if (weekIndex >= 0) {
        weeklyDoses[weekIndex] = currentDose;
      }
    }

    // The weeks before currentDoseStartWeekIndex remain filled with startingDose
    // (already set during initialization)

    return weeklyDoses;
  }
}

class MedicationRecord {
  final DateTime date;
  final double dose;
  final bool taken;

  MedicationRecord({
    required this.date,
    required this.dose,
    required this.taken,
  });
}

class ChartBounds {
  final double minY;
  final double maxY;
  final double interval;

  const ChartBounds({
    required this.minY,
    required this.maxY,
    required this.interval,
  });
}

ChartBounds calculateChartBounds(
    List<PredictionEntity> onData, List<PredictionEntity> offData) {
  final allValues = [...offData, ...onData].map((e) => e.value).toList();

  if (allValues.isEmpty) {
    return const ChartBounds(minY: 0, maxY: 100, interval: 20);
  }

  final minVal = allValues.reduce((a, b) => a < b ? a : b);
  final maxVal = allValues.reduce((a, b) => a > b ? a : b);

  // final minY = (minVal / 10).floorToDouble() * 10 - 10;
  // final maxY = (maxVal / 10).ceilToDouble() * 10 + 10;

  final minY = (minVal - 10).roundToDouble();
  final maxY = (maxVal + 10).roundToDouble();
  final interval = ((maxY - minY) / 4).roundToDouble();

  return ChartBounds(minY: minY, maxY: maxY, interval: interval);
}
