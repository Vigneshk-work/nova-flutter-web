import '../../../domain/entity/request_entity/prediction_chart_request_entity.dart';

class PredictionChartDataRequestModel {
  final double weightBaseline;
  final double hba1cBaseline;
  final int sex;
  final int yearOfBirth;
  final double weight;
  final int conMeds;
  final int forecastPeriod;
  final List<num> doses;
  final List<Observation> obsOverTime;
  final bool offTreatment;
  final int? diabetesDuration;
  final double? bmi;
  final int? hispanicOrLatino;

  PredictionChartDataRequestModel(
      {required this.weightBaseline,
      required this.conMeds,
      required this.weight,
      required this.hba1cBaseline,
      required this.sex,
      required this.yearOfBirth,
      required this.forecastPeriod,
      required this.doses,
      required this.obsOverTime,
      required this.offTreatment,
      this.diabetesDuration,
      this.bmi,
      this.hispanicOrLatino});

  factory PredictionChartDataRequestModel.fromEntity(PredictionChartDataRequestEntity entity) {
    return PredictionChartDataRequestModel(
      weightBaseline: entity.weightBaseline,
      hba1cBaseline: entity.hba1cBaseline,
      sex: entity.sex,
      yearOfBirth: entity.yearOfBirth,
      conMeds: entity.conMeds,
      forecastPeriod: entity.forecastPeriod,
      doses: entity.doses,
      obsOverTime: entity.obsOverTime.map((e) => Observation(time: e.time, value: e.value)).toList(),
      offTreatment: entity.offTreatment,
      diabetesDuration: entity.diabetesDuration ?? 12,
      bmi: entity.bmi ?? 32.3,
      hispanicOrLatino: entity.hispanicOrLatino ?? 0,
      weight: entity.weight ?? entity.weightBaseline,
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{
        "weight": weight,
        "weightBaseline": weightBaseline,
        "hba1cBaseline": hba1cBaseline,
        "sex": sex,
      if (yearOfBirth != null) "yearOfBirth": yearOfBirth,
      "race": 1,
        "conMeds": conMeds,
      "forecastPeriod": forecastPeriod,
        "doses": doses,
        "obsOverTime": obsOverTime.map((e) => e.toJson()).toList(),
        "offTreatment": offTreatment,
        "deviations": true,
      };
    if (diabetesDuration != null) map["diabetesDuration"] = diabetesDuration;
    if (bmi != null) map["bmi"] = bmi;
    if (hispanicOrLatino != null) map["hispanicOrLatino"] = hispanicOrLatino;
    return map;
  }
}

class Observation {
  final int time;
  final double value;

  Observation({
    required this.time,
    required this.value,
  });

  Map<String, dynamic> toJson() => {
        "time": time,
        "value": value,
      };
}
