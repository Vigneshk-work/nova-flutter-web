part of 'get_weight_treat_off_chart__bloc.dart';

abstract class GetWeightChartDataEvent extends Equatable {
  const GetWeightChartDataEvent();

  @override
  List<Object> get props => [];
}

final class GetWeightChartData extends GetWeightChartDataEvent {
  // final WeightReductionOffTreatmentReqEntity requestEntity;
  final double weightBaseLine;
  final double hba1cBaseline;
  final String sex;
  final double dose;
  final int yearOfBirth;
  final int forecastPeriod;
  final int conMeds;
  // final String diabetesDuration;
  final String selectedMedication;
  final double? startingDose;
  final String? startDate;
  final int? doseDuration;
  final String? currentDoseStartDate;
  final List<Map<String, dynamic>>? medicationLogs;
  final List<double>? doses;
  final String? diagnosisYear;

  // const GetWeightTreatOffChartData({required this.requestEntity});

  const GetWeightChartData({
    required this.weightBaseLine,
    // required this.diabetesDuration,
    required this.hba1cBaseline,
    required this.dose,
    required this.sex,
    required this.yearOfBirth,
    required this.forecastPeriod,
    required this.conMeds,
    required this.selectedMedication,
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
