import '../../../domain/entity/response_entity/prediction_chart_response_entity.dart';
import '../../model/response_models/prediction_chart_response_model.dart';

//convert the model to entity

extension PredictionChartModelMapper on PredictionChartDataResponseModel {
  PredictionChartDataResponseEntity toEntity() {
    return PredictionChartDataResponseEntity(
      prediction: prediction.map((p) => p.toEntity()).toList(),
    );
  }
}

extension PredictionModelMapper on Prediction {
  PredictionEntity toEntity() {
    return PredictionEntity(
      time: time,
      value: value,
      low: low,
      up: up,
    );
  }
}
