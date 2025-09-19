import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:novo_website/core/networks/dio.dart';
import 'package:novo_website/injection_container.dart';

import '../../../../../core/utils/helper.dart';
import '../../../domain/entity/request_entity/prediction_chart_request_entity.dart';
import '../../../domain/entity/response_entity/prediction_chart_response_entity.dart';
import '../../../domain/usecase/weight_chart_usecase/get_weight_on_treat_usecase.dart';
import '../../../domain/usecase/weight_chart_usecase/get_weight_treat_off_chart_usecase.dart';
import '../../../utils/prediction_range_calculator.dart';

part 'get_weight_treat_off_chart__event.dart';
part 'get_weight_treat_off_chart__state.dart';

class GetWeightChartDataBloc
    extends Bloc<GetWeightChartDataEvent, GetWeightChartDataState> {
  final GetWeightTreatOffChartDataUseCase getWeightTreatOffChartDataUseCase;
  final GetWeightOnTreatUseCase getWeightOnTreatUseCase;
  final DioClient dioClient = sl<DioClient>();

  GetWeightChartDataBloc({
    required this.getWeightOnTreatUseCase,
    required this.getWeightTreatOffChartDataUseCase,
  }) : super(const GetWeightTreatOffChartInitial()) {
    on<GetWeightChartData>(_onGetWeightTreatOffChartData);
  }

  Future<void> _onGetWeightTreatOffChartData(
      GetWeightChartData event, Emitter<GetWeightChartDataState> emit) async {
    emit(const WeightChartLoading());

    try {
      // Helper for default obsOverTime for weight
      List<ObservationEntity> getDefaultObsOverTime() {
        return [
          ObservationEntity(time: 4, value: 98.7),
          ObservationEntity(time: 8, value: 97.4),
          ObservationEntity(time: 12, value: 97.2),
          ObservationEntity(time: 16, value: 95.3),
        ];
      }
      // Helper for default Ozempic doses for weight
      List<double> getDefaultOzempicDoses() {
        return [
          0.25, 0.25, 0.25, 0.25,
          0.5, 0.5, 0.5, 0.5,
          1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0
        ];
      }
      // Helper for default Rybelsus doses for weight
      List<double> getDefaultRybelsusDoses() {
        return [
          ...List.filled(28, 3.0),
          ...List.filled(28, 7.0),
          ...List.filled(56, 14.0),
        ];
      }

      // Off-treatment request (selected medication, offTreatment: true)
      final offTreatmentRequest = PredictionChartDataRequestEntity(
        conMeds: event.conMeds,
        weightBaseline: event.weightBaseLine,
        yearOfBirth: event.yearOfBirth,
        sex: PredictionInputHelper.parseSexToInt(event.sex),
        hba1cBaseline: event.hba1cBaseline,
        forecastPeriod: event.forecastPeriod,
        weight: event.weightBaseLine,
        offTreatment: true,
        doses: [],
        obsOverTime: event.medicationLogs != null && event.medicationLogs!.isNotEmpty
          ? event.medicationLogs!.map((e) => ObservationEntity(time: e['time'], value: e['value'])).toList()
          : getDefaultObsOverTime(),
        selectedMedication: event.selectedMedication,
        diagnosisYear: event.diagnosisYear,
      );

      // On-treatment oral (Rybelsus)
      final oralDoses = event.doses?.isNotEmpty == true && event.selectedMedication.toLowerCase() == 'rybelsus'
        ? event.doses!
        : getDefaultRybelsusDoses();
      final onTreatmentOralRequest = offTreatmentRequest.copyWith(
        offTreatment: false,
        doses: oralDoses,
        selectedMedication: 'rybelsus',
      );

      // On-treatment injectable (Ozempic)
      final injectableDoses = event.doses?.isNotEmpty == true && event.selectedMedication.toLowerCase() == 'ozempic'
        ? event.doses!
        : getDefaultOzempicDoses();
      final onTreatmentInjectableRequest = offTreatmentRequest.copyWith(
        offTreatment: false,
        doses: injectableDoses,
        selectedMedication: 'ozempic',
      );

      final results = await Future.wait([
        getWeightTreatOffChartDataUseCase(
          medicationEndpoint: event.selectedMedication.toLowerCase(),
          request: offTreatmentRequest,
        ),
        getWeightOnTreatUseCase(
          medicationEndpoint: 'rybelsus',
          request: onTreatmentOralRequest,
        ),
        getWeightOnTreatUseCase(
          medicationEndpoint: 'ozempic',
          request: onTreatmentInjectableRequest,
        ),
      ]);

      final offResult = results[0];
      final oralResult = results[1];
      final injectableResult = results[2];

      if (offResult.isLeft() || oralResult.isLeft() || injectableResult.isLeft()) {
        emit(WeightChartFailure(
          message: offResult.fold((f) => f.message, (_) => '') +
                  oralResult.fold((f) => f.message, (_) => '') +
                  injectableResult.fold((f) => f.message, (_) => ''),
        ));
        return;
      }

      final offData = offResult.getOrElse(() => const PredictionChartDataResponseEntity(prediction: []));
      final oralData = oralResult.getOrElse(() => const PredictionChartDataResponseEntity(prediction: []));
      final injectableData = injectableResult.getOrElse(() => const PredictionChartDataResponseEntity(prediction: []));

      if (offData.prediction.isEmpty || oralData.prediction.isEmpty || injectableData.prediction.isEmpty) {
        emit(const WeightChartFailure(message: "No prediction data available"));
        return;
      }

      final bounds = calculateChartBounds(oralData.prediction + injectableData.prediction, offData.prediction);
      final minY = bounds.minY;
      final maxY = bounds.maxY;
      final interval = bounds.interval;

      emit(WeightChartDataLoaded(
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
      emit(WeightChartFailure(message: e.toString()));
    }
  }
}
