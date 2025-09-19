import '../domain/entity/response_entity/prediction_chart_response_entity.dart';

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

ChartBounds calculateChartBounds(List<PredictionEntity> onData, List<PredictionEntity> offData) {
  final allValues = [...offData, ...onData].map((e) => e.value).toList();

  if (allValues.isEmpty) {
    return const ChartBounds(minY: 0, maxY: 100, interval: 20);
  }

  final minVal = allValues.reduce((a, b) => a < b ? a : b);
  final maxVal = allValues.reduce((a, b) => a > b ? a : b);

  final minY = (minVal / 10).floorToDouble() * 10 - 10;
  final maxY = (maxVal / 10).ceilToDouble() * 10 + 10;
  final interval = ((maxY - minY) / 4).roundToDouble();

  return ChartBounds(minY: minY, maxY: maxY, interval: interval);
}
