import 'package:dartz/dartz.dart';
import 'package:novo_website/core/errors/failures.dart';

import 'package:novo_website/features/predictions/data/datasource/remote_data_source/predictions_data_source.dart';
import 'package:novo_website/features/predictions/data/mapper/response_mapper/prediction_chart_response_mapper.dart';
import 'package:novo_website/features/predictions/domain/entity/request_entity/prediction_chart_request_entity.dart';
import 'package:novo_website/features/predictions/domain/entity/response_entity/prediction_chart_response_entity.dart';
import 'package:novo_website/features/predictions/domain/repo/prediction_repo.dart';

import '../mapper/request_mapper/prediction_chart_request_mapper.dart';

class PredictionRepositoryImpl extends PredictionRepo {
  final PredictionsDataSource predictionsDataSource;
  PredictionRepositoryImpl(this.predictionsDataSource);

  @override
  Future<Either<Failure, PredictionChartDataResponseEntity>> getWeightChartData(
      String medicationEndpoint, PredictionChartDataRequestEntity request) async {
    try {
      final response =
          await predictionsDataSource.getWeightChartData(medicationEndpoint, request.toModel());
      return Right(response.toEntity());
    } catch (e) {
      return Left(
        ServerFailure("Unexpected error occurred. Please try again."),
      );
    }
  }

  @override
  Future<Either<Failure, PredictionChartDataResponseEntity>>
      getBloodSugarChartData(String medicationEndpoint, PredictionChartDataRequestEntity request) async {
    try {
      final response =
          await predictionsDataSource.getBloodSugarChartData(medicationEndpoint, request.toModel());
      return Right(response.toEntity());
    } catch (e) {
      return Left(
        ServerFailure("Unexpected error occurred. Please try again."),
      );
    }
  }
}
