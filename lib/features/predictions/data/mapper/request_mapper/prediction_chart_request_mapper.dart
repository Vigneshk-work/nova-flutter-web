// data/mapper/weight_reduction_off_treatment_mapper.dart

//converts the entity to model

import '../../../domain/entity/request_entity/prediction_chart_request_entity.dart';
import '../../model/request_models/prediction_chart_request_model.dart';

extension PredictionChartRequestEntityMapper
    on PredictionChartDataRequestEntity {
  PredictionChartDataRequestModel toModel() {
    int calculatedDiabetesDuration = 1;
    if (diagnosisYear != null) {
      try {
        final parsedYear = int.parse(diagnosisYear!);
        final currentYear = DateTime.now().year;
        calculatedDiabetesDuration = parsedYear == currentYear ? 1 : currentYear - parsedYear;
      } catch (_) {
        calculatedDiabetesDuration = 1;
      }
    }
    return PredictionChartDataRequestModel(
      weightBaseline: weightBaseline,
      hba1cBaseline: hba1cBaseline,
      sex: sex,
      yearOfBirth: yearOfBirth,
      forecastPeriod: forecastPeriod,
      doses: doses,
      offTreatment: offTreatment,
      weight: weight ?? 0,
      conMeds: conMeds,
      obsOverTime: obsOverTime
          .map((e) => Observation(time: e.time, value: e.value))
          .toList(),
      diabetesDuration: diabetesDuration ?? calculatedDiabetesDuration,
      bmi: bmi,
      hispanicOrLatino: hispanicOrLatino,
    );
  }
}
