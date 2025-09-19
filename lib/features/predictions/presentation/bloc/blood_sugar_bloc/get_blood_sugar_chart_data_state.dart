part of 'get_blood_sugar_chart_data_bloc.dart';


abstract class GetBloodSugarChartDataState extends Equatable {

  const GetBloodSugarChartDataState();

  @override
  List<Object> get props => [];
}

final class GetBloodSugarChartDataInitial extends GetBloodSugarChartDataState {

  const GetBloodSugarChartDataInitial();

  @override
  List<Object> get props => [];
}


final class BloodSugarChartLoading extends GetBloodSugarChartDataState {
  const BloodSugarChartLoading();

  @override
  List<Object> get props => [];
}

final class BloodSugarChartLoaded extends GetBloodSugarChartDataState {
  final PredictionChartDataResponseEntity offTreatmentChartData;
  final PredictionChartDataResponseEntity onTreatmentOralChartData;
  final PredictionChartDataResponseEntity onTreatmentInjectableChartData;
  final double minY;
  final double maxY;
  final double interval;
  final PredictionRangeCalculator offTreatmentDataRange;
  final PredictionRangeCalculator onTreatmentOralDataRange;
  final PredictionRangeCalculator onTreatmentInjectableDataRange;

  const BloodSugarChartLoaded({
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

final class BloodSugarChartFailure extends GetBloodSugarChartDataState {
  final String message;

  const BloodSugarChartFailure(this.message);

  @override
  List<Object> get props => [message];
}