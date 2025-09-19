import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../../core/constants/api_constants.dart';
import '../../../../../core/networks/dio.dart';
import '../../model/request_models/prediction_chart_request_model.dart';
import '../../model/response_models/prediction_chart_response_model.dart';

abstract class PredictionsDataSource {
  Future<PredictionChartDataResponseModel> getWeightChartData(
      String medicationEndpoint, PredictionChartDataRequestModel model);
  Future<PredictionChartDataResponseModel> getBloodSugarChartData(
      String medicationEndpoint, PredictionChartDataRequestModel request);
}

class PredictionsDataSourceImpl implements PredictionsDataSource {
  final DioClient dioClient;
  PredictionsDataSourceImpl(this.dioClient);
  // Helper method to get medication endpoint
  String _getMedicationEndpoint(String medication) {
    return medication
        .toLowerCase(); // Convert "Ozempic" to "ozempic", "Rybelsus" to "rybelsus"
  }

  @override
  Future<PredictionChartDataResponseModel> getWeightChartData(
      String medicationEndpoint, PredictionChartDataRequestModel model) async {
    try {
      final response = await dioClient.dioWithoutToken.post(
        '${ApiConstants.baseUrl}/patient/predictions/$medicationEndpoint/weight',
        options: Options(
          headers: {
            'Content-Type': 'application/json',
          },
        ),
        data: jsonEncode(model.toJson()),
      );
      if (response.statusCode == 200) {
        return PredictionChartDataResponseModel.fromJson(response.data['data']);
      } else {
        throw Exception('${response.statusMessage}');
      }
    } on DioException catch (e) {
      throw Exception(' ${e.message}');
    }
  }

  @override
  Future<PredictionChartDataResponseModel> getBloodSugarChartData(
      String medicationEndpoint, PredictionChartDataRequestModel request) async {
    try {
      final response = await dioClient.dioWithoutToken.post(
        '${ApiConstants.baseUrl}/patient/predictions/$medicationEndpoint/hba1c',
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'x-access-token': '0c46f47c-6378-4371-81ec-e6c16fe0137a'
          },
        ),
        data: jsonEncode(request.toJson()),
      );
      if (response.statusCode == 200) {
        return PredictionChartDataResponseModel.fromJson(response.data['data']);
      } else {
        throw Exception(
            '${response.statusMessage} and ${response.data["message"]}');
      }
    } on DioException catch (e) {
      print(e);
      throw Exception(' ${e.message}');
    }
  }
}
