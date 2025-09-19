import '../domain/entity/response_entity/prediction_chart_response_entity.dart';

class PredictionRangeCalculator {
  final double totalLow;
  final double totalUp;

  PredictionRangeCalculator({required this.totalLow, required this.totalUp});
}

PredictionRangeCalculator calculateTotals(List<PredictionEntity> predictions) {
  if (predictions.isEmpty) {
    return PredictionRangeCalculator(totalLow: 0, totalUp: 0);
  }

  double totalLow = predictions
      .map((e) => e.low)
      .reduce((a, b) => a < b ? a : b);

  double totalUp = predictions
      .map((e) => e.up)
      .reduce((a, b) => a > b ? a : b);

  return PredictionRangeCalculator(totalLow: totalLow, totalUp: totalUp);
}
