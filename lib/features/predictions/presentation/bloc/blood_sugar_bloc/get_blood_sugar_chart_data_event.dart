part of 'get_blood_sugar_chart_data_bloc.dart';

abstract class GetBloodSugarChartDataEvent extends Equatable {
  const GetBloodSugarChartDataEvent();

  @override
  List<Object> get props => [];
}

final class GetBloodSugarChartData extends GetBloodSugarChartDataEvent {
  final double weightBaseLine;
  final double hba1cBaseline;

  final String sex;
  final double dose;

  final int yearOfBirth;
  final int forecastPeriod;
  final int conMeds;
  final String selectedMedication;
  // final String diabetesDuration;
  final double? startingDose;
  final String? startDate;
  final int? doseDuration;
  final String? currentDoseStartDate;
  final List<Map<String, dynamic>>? medicationLogs;
  final List<double>? doses;
  final String? diagnosisYear;

  const GetBloodSugarChartData({
    // required this.diabetesDuration,
    required this.weightBaseLine,
    required this.conMeds,
    required this.selectedMedication,
    required this.hba1cBaseline,
    required this.dose,
    required this.sex,
    required this.yearOfBirth,
    required this.forecastPeriod,
    this.startingDose,
    this.startDate,
    this.doseDuration,
    this.currentDoseStartDate,
    this.medicationLogs,
    this.doses,
    this.diagnosisYear,
  });

  @override
  List<Object> get props => [
        // diabetesDuration,
        conMeds,
        weightBaseLine,
        hba1cBaseline,
        sex,
        yearOfBirth,
        forecastPeriod,
        dose,
        selectedMedication,
        doses ?? [],
        diagnosisYear ?? '',
      ];
}
