import 'package:dartz/dartz.dart';
import 'package:novo_website/features/predictions/domain/repo/prediction_repo.dart';

import '../../../../../core/errors/failures.dart';
import '../../entity/request_entity/prediction_chart_request_entity.dart';
import '../../entity/response_entity/prediction_chart_response_entity.dart';

class GetBloodSugarOffTreatmentUseCase {
  final PredictionRepo predictionRepo;
  GetBloodSugarOffTreatmentUseCase({required this.predictionRepo});

  Future<Either<Failure, PredictionChartDataResponseEntity>> call({
    required String medicationEndpoint,
    required PredictionChartDataRequestEntity request,
  }) async {
    return await predictionRepo.getBloodSugarChartData(medicationEndpoint, request);
  }
}
