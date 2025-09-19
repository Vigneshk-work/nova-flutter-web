import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:novo_website/core/networks/dio.dart';
import 'package:novo_website/features/predictions/domain/usecase/blood_sugar_chart_usecase/get_blood_sugar_off_treamt_usecase.dart';
import 'package:novo_website/features/predictions/domain/usecase/blood_sugar_chart_usecase/get_blood_sugar_on_treat_usecase.dart';
import 'package:novo_website/injection_container.dart';
import 'package:novo_website/features/predictions/data/model/request_models/prediction_chart_request_model.dart';
import 'package:novo_website/core/utils/helper.dart';
import 'dart:convert';

import '../../../../../core/utils/helper.dart';
import '../../../domain/entity/request_entity/prediction_chart_request_entity.dart';
import '../../../domain/entity/response_entity/prediction_chart_response_entity.dart';
import '../../../utils/prediction_range_calculator.dart';
part 'get_blood_sugar_chart_data_event.dart';
part 'get_blood_sugar_chart_data_state.dart';

class GetBloodSugarChartDataBloc
    extends Bloc<GetBloodSugarChartDataEvent, GetBloodSugarChartDataState> {
  final GetBloodSugarOffTreatmentUseCase getBloodSugarOffTreatmentUseCase;
  final GetBloodSugarOnTreatUseCase getBloodSugarOnTreatUseCase;
  final DioClient dioClient = sl<DioClient>();

  GetBloodSugarChartDataBloc({
    required this.getBloodSugarOffTreatmentUseCase,
    required this.getBloodSugarOnTreatUseCase,
  }) : super(const GetBloodSugarChartDataInitial()) {
    on<GetBloodSugarChartData>(_onGetBloodSugarChartData);
  }

  Future<void> _onGetBloodSugarChartData(GetBloodSugarChartData event,
      Emitter<GetBloodSugarChartDataState> emit) async {
    emit(const BloodSugarChartLoading());

    try {
      // Helper for default obsOverTime
      List<ObservationEntity> getDefaultObsOverTime() {
        return [
          ObservationEntity(time: 4, value: 8.5),
          ObservationEntity(time: 8, value: 8.0),
          ObservationEntity(time: 12, value: 7.5),
          ObservationEntity(time: 16, value: 7.5),
        ];
      }
      // Helper for default Ozempic doses
      List<double> getDefaultOzempicDoses() {
        return [
          0.25, 0.25, 0.25, 0.25,
          0.5, 0.5, 0.5, 0.5,
          1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0
        ];
      }
      // Helper for default Rybelsus doses
      List<double> getDefaultRybelsusDoses() {
        return [
          ...List.filled(28, 3.0),
          ...List.filled(28, 7.0),
          ...List.filled(56, 14.0),
        ];
      }

      // Off-treatment request (selected medication, offTreatment: true)
      final offTreatmentRequest = PredictionChartDataRequestEntity(
        weightBaseline: event.weightBaseLine,
        yearOfBirth: event.yearOfBirth,
        sex: PredictionInputHelper.parseSexToInt(event.sex),
        hba1cBaseline: event.hba1cBaseline,
        forecastPeriod: event.forecastPeriod,
        weight: event.weightBaseLine,
        offTreatment: true,
        doses: [],
        conMeds: event.conMeds,
        obsOverTime: event.medicationLogs != null && event.medicationLogs!.isNotEmpty
          ? event.medicationLogs!.map((e) => ObservationEntity(time: e['time'], value: e['value'])).toList()
          : getDefaultObsOverTime(),
        selectedMedication: event.selectedMedication,
        diagnosisYear: event.diagnosisYear,
      );
      print('Off-treatment request: \\${offTreatmentRequest}');
      print('Off-treatment JSON: ' + jsonEncode(PredictionChartDataRequestModel.fromEntity(offTreatmentRequest).toJson()));

      // On-treatment oral (Rybelsus)
      final oralDoses = event.doses?.isNotEmpty == true && event.selectedMedication.toLowerCase() == 'rybelsus'
        ? event.doses!
        : getDefaultRybelsusDoses();
      final onTreatmentOralRequest = offTreatmentRequest.copyWith(
        offTreatment: false,
        doses: oralDoses,
        selectedMedication: 'Rybelsus',
      );
      print('On-treatment oral request: \\${onTreatmentOralRequest}');
      print('On-treatment oral JSON: ' + jsonEncode(PredictionChartDataRequestModel.fromEntity(onTreatmentOralRequest).toJson()));

      // On-treatment injectable (Ozempic)
      final injectableDoses = event.doses?.isNotEmpty == true && event.selectedMedication.toLowerCase() == 'ozempic'
        ? event.doses!
        : getDefaultOzempicDoses();
      final onTreatmentInjectableRequest = offTreatmentRequest.copyWith(
        offTreatment: false,
        doses: injectableDoses,
        selectedMedication: 'Ozempic',
      );
      print('On-treatment injectable request: \\${onTreatmentInjectableRequest}');
      print('On-treatment injectable JSON: ' + jsonEncode(PredictionChartDataRequestModel.fromEntity(onTreatmentInjectableRequest).toJson()));

      final results = await Future.wait([
        getBloodSugarOffTreatmentUseCase(
          medicationEndpoint: event.selectedMedication.toLowerCase(),
          request: offTreatmentRequest,
        ),
        getBloodSugarOnTreatUseCase(
          medicationEndpoint: 'rybelsus',
          request: onTreatmentOralRequest,
        ),
        getBloodSugarOnTreatUseCase(
          medicationEndpoint: 'ozempic',
          request: onTreatmentInjectableRequest,
        ),
      ]);

      final offResult = results[0];
      final oralResult = results[1];
      final injectableResult = results[2];

      if (offResult.isLeft() || oralResult.isLeft() || injectableResult.isLeft()) {
        emit(BloodSugarChartFailure(
          offResult.fold((f) => f.message, (_) => '') +
                  oralResult.fold((f) => f.message, (_) => '') +
                  injectableResult.fold((f) => f.message, (_) => ''),
        ));
        return;
      }

      final offData = offResult.getOrElse(() => const PredictionChartDataResponseEntity(prediction: []));
      final oralData = oralResult.getOrElse(() => const PredictionChartDataResponseEntity(prediction: []));
      final injectableData = injectableResult.getOrElse(() => const PredictionChartDataResponseEntity(prediction: []));

      if (offData.prediction.isEmpty || oralData.prediction.isEmpty || injectableData.prediction.isEmpty) {
        emit(const BloodSugarChartFailure("No prediction data available"));
        return;
      }

      final bounds = calculateChartBounds(oralData.prediction + injectableData.prediction, offData.prediction);
      final minY = bounds.minY;
      final maxY = bounds.maxY;
      final interval = bounds.interval;

      emit(BloodSugarChartLoaded(
        offTreatmentChartData: offData,
        onTreatmentOralChartData: oralData,
        onTreatmentInjectableChartData: injectableData,
        minY: minY,
        maxY: maxY,
        interval: interval,
        offTreatmentDataRange: calculateTotals(offData.prediction),
        onTreatmentOralDataRange: calculateTotals(oralData.prediction),
        onTreatmentInjectableDataRange: calculateTotals(injectableData.prediction),
      ));
    } catch (e) {
      emit(BloodSugarChartFailure(e.toString()));
    }
  }
}
