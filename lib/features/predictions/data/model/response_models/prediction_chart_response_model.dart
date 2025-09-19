// ✅ Root model with null-safe parsing
class PredictionChartDataResponseModel {
  final List<Prediction> prediction;

  PredictionChartDataResponseModel({
    required this.prediction,
  });

  factory PredictionChartDataResponseModel.fromJson(Map<String, dynamic> json) {
    return PredictionChartDataResponseModel(
      prediction: (json['prediction'] as List<dynamic>?)
          ?.map((e) => Prediction.fromJson(e as Map<String, dynamic>))
          .toList() ??
          [], // ✅ fallback to empty list
    );
  }
}



// ✅ Prediction model with null-safe parsing
class Prediction {
  final int time;
  final double value;
  final double low;
  final double up;

  Prediction({
    required this.time,
    required this.value,
    required this.low,
    required this.up,
  });

  factory Prediction.fromJson(Map<String, dynamic> json) {
    return Prediction(
      time: json['time'] ?? 0,
      value: (json['value'] as num?)?.toDouble() ?? 0.0,
      low: (json['low'] as num?)?.toDouble() ?? 0.0,
      up: (json['up'] as num?)?.toDouble() ?? 0.0,
    );
  }
}
