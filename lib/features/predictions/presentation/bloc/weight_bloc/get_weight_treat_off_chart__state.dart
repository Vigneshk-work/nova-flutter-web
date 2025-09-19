part of 'get_weight_treat_off_chart__bloc.dart';

abstract class GetWeightChartDataState extends Equatable {
  const GetWeightChartDataState();

  @override
  List<Object> get props => [];

}

final class GetWeightTreatOffChartInitial extends GetWeightChartDataState {

  const GetWeightTreatOffChartInitial();

  @override
  List<Object> get props => [];
}

final class WeightChartLoading extends GetWeightChartDataState {
  const WeightChartLoading();

  @override
  List<Object> get props => [];

}

final class WeightChartFailure extends GetWeightChartDataState {
  final String message;

  const WeightChartFailure({required this.message});

  @override
  List<Object> get props => [];

}

final class WeightChartDataLoaded extends GetWeightChartDataState {
  final PredictionChartDataResponseEntity offTreatmentChartData;
  final PredictionChartDataResponseEntity onTreatmentOralChartData;
  final PredictionChartDataResponseEntity onTreatmentInjectableChartData;
  final double minY;
  final double maxY;
  final double interval;
  final PredictionRangeCalculator offTreatmentDataRange;
  final PredictionRangeCalculator onTreatmentOralDataRange;
  final PredictionRangeCalculator onTreatmentInjectableDataRange;

  const WeightChartDataLoaded({
    required this.offTreatmentChartData,
    required this.onTreatmentOralChartData,
    required this.onTreatmentInjectableChartData,
    required this.minY,
        required this.maxY,
        required this.interval,
    required this.offTreatmentDataRange,
    required this.onTreatmentOralDataRange,
    required this.onTreatmentInjectableDataRange,
      });

  @override
  List<Object> get props => [
    offTreatmentChartData,
    onTreatmentOralChartData,
    onTreatmentInjectableChartData,
    minY,
    maxY,
    interval,
    offTreatmentDataRange,
    onTreatmentOralDataRange,
    onTreatmentInjectableDataRange,
  ];
}