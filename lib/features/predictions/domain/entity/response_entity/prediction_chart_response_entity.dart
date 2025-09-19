import 'package:equatable/equatable.dart';

// domain/entities/weight_reduction_off_treat_entity.dart

class PredictionChartDataResponseEntity extends Equatable {
  final List<PredictionEntity> prediction;

  const PredictionChartDataResponseEntity({
    required this.prediction,
  });

  @override
  List<Object> get props => [prediction];

  @override
  bool get stringify => true; // Enables auto toString()
}

class PredictionEntity extends Equatable {
  final int time;
  final double value;
  final double low;
  final double up;

  const PredictionEntity({
    required this.time,
    required this.value,
    required this.low,
    required this.up,
  });

  @override
  List<Object> get props => [time, value, low, up];

  @override
  bool get stringify => true; // Enables auto toString()
}
