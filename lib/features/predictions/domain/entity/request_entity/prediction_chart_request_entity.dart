// domain/entities/weight_reduction_off_treatment_req_entity.dart

import 'package:equatable/equatable.dart';

class PredictionChartDataRequestEntity extends Equatable {
  final double weightBaseline;
  final double hba1cBaseline;
  final int sex;
  final int yearOfBirth;
  final int conMeds;
  final int forecastPeriod;
  final List<num> doses;

  final bool offTreatment;
  // final String diabetesDuration;
  final String selectedMedication;
  final double? weight;
  final List<ObservationEntity> obsOverTime;
  final int? diabetesDuration;
  final double? bmi;
  final int? hispanicOrLatino;
  final String? diagnosisYear;

  const PredictionChartDataRequestEntity(
      {this.weight,
      required this.weightBaseline,
      // required this.diabetesDuration,
      required this.obsOverTime,
      required this.conMeds,
      required this.hba1cBaseline,
      required this.sex,
      required this.yearOfBirth,
      required this.forecastPeriod,
      required this.doses,
      required this.offTreatment,
      required this.selectedMedication,
      this.diabetesDuration,
      this.bmi,
      this.hispanicOrLatino,
      this.diagnosisYear});

  @override
  List<Object> get props => [
        obsOverTime,
        weightBaseline,
        hba1cBaseline,
        sex,
        yearOfBirth,
        forecastPeriod,
        doses,
        offTreatment,
        conMeds,
        selectedMedication,
        diabetesDuration ?? 0,
        bmi ?? 0.0,
        hispanicOrLatino ?? 0,
        diagnosisYear ?? '',
      ];

  @override
  bool get stringify => true; // Enables auto toString()

  PredictionChartDataRequestEntity copyWith({
    double? weightBaseline,
    double? hba1cBaseline,
    int? sex,
    List<ObservationEntity>? obsOverTime,
    int? yearOfBirth,
    int? forecastPeriod,
    List<num>? doses,
    bool? offTreatment,
    double? weight,
    int? conMeds,
    String? selectedMedication,
    int? diabetesDuration,
    double? bmi,
    int? hispanicOrLatino,
    String? diagnosisYear,
  }) {
    return PredictionChartDataRequestEntity(
      weightBaseline: weightBaseline ?? this.weightBaseline,
      hba1cBaseline: hba1cBaseline ?? this.hba1cBaseline,
      sex: sex ?? this.sex,
      yearOfBirth: yearOfBirth ?? this.yearOfBirth,
      forecastPeriod: forecastPeriod ?? this.forecastPeriod,
      doses: doses ?? this.doses,
      offTreatment: offTreatment ?? this.offTreatment,
      weight: weight ?? this.weight,
      conMeds: conMeds ?? this.conMeds,
      obsOverTime: obsOverTime ?? this.obsOverTime,
      selectedMedication: selectedMedication ?? this.selectedMedication,
      diabetesDuration: diabetesDuration ?? this.diabetesDuration,
      bmi: bmi ?? this.bmi,
      hispanicOrLatino: hispanicOrLatino ?? this.hispanicOrLatino,
      diagnosisYear: diagnosisYear ?? this.diagnosisYear,
    );
  }
}

class ObservationEntity {
  final int time;
  final double value;

  ObservationEntity({
    required this.time,
    required this.value,
  });
}
