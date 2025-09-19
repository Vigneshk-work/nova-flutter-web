import 'package:dartz/dartz.dart';
import 'package:novo_website/core/errors/failures.dart';

import '../entity/request_entity/prediction_chart_request_entity.dart';
import '../entity/response_entity/prediction_chart_response_entity.dart';

abstract class PredictionRepo {
  Future<Either<Failure, PredictionChartDataResponseEntity>> getWeightChartData(
      String medicationEndpoint, PredictionChartDataRequestEntity request);
  Future<Either<Failure, PredictionChartDataResponseEntity>>
      getBloodSugarChartData(String medicationEndpoint, PredictionChartDataRequestEntity request);
}
