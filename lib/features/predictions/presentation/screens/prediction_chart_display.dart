// File: prediction_chart_display.dart
import 'package:flutter/material.dart';
import 'package:novo_website/features/predictions/domain/entity/response_entity/prediction_chart_response_entity.dart';
import 'package:novo_website/features/predictions/presentation/bloc/blood_sugar_bloc/get_blood_sugar_chart_data_bloc.dart';
import 'package:novo_website/features/predictions/presentation/bloc/weight_bloc/get_weight_treat_off_chart__bloc.dart';
import 'package:novo_website/features/predictions/presentation/widgets/all_predictions_chart_header.dart';
import 'package:novo_website/features/predictions/presentation/widgets/prediction_line_chart.dart';
import 'package:novo_website/features/predictions/presentation/widgets/tirnalge_container.dart';
import '../../../../core/constants/api_constants.dart';

class PredictionChartDisplay extends StatelessWidget {
  final ChartType chartType;
  final Function(int index) onPointTap;
  final String metric;
  final Color predictionValueColor;
  final BloodSugarChartLoaded? bloodSugarData;
  final WeightChartDataLoaded? weightData;
  final String startDate;
  final Map<String, dynamic>? answers;

  const PredictionChartDisplay(
      {super.key,
      required this.chartType,
      required this.onPointTap,
      required this.metric,
      required this.predictionValueColor,
      this.bloodSugarData,
      this.weightData,
      this.answers,
      required this.startDate});

  bool get _hasData {
    return (chartType == ChartType.hba1c && bloodSugarData != null) ||
        (chartType == ChartType.weight && weightData != null);
  }

  String get _chartType {
    return chartType == ChartType.hba1c ? 'Blood Sugar' : 'Weight';
  }

  String get _levelRange {
    if (chartType == ChartType.hba1c && bloodSugarData != null) {
      return "${bloodSugarData!.onTreatmentOralDataRange.totalLow.round()} - ${bloodSugarData!.onTreatmentOralDataRange.totalUp.round()}";
    } else if (chartType == ChartType.weight && weightData != null) {
      return "${weightData!.onTreatmentOralDataRange.totalLow.round()} - ${weightData!.onTreatmentOralDataRange.totalUp.round()}";
    }
    return "N/A";
  }

  @override
  Widget build(BuildContext context) {
    print("this is startMonth $startDate");
    if (!_hasData) {
      return Column(
        children: [
          _buildSpeechBubble(),
          const SizedBox(height: 10),
          _buildNoDataCardWithHeader(context),
        ],
      );
    }

    return Column(
      children: [
        _buildSpeechBubble(),
        const SizedBox(height: 10),
        _buildChartWithHeader(context),
      ],
    );
  }

  Widget _buildNoDataCardWithHeader(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.48,
      child: Stack(
        children: [
          Positioned.fill(
            top: 18,
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              child: Container(
                padding: const EdgeInsets.all(16),
                width: double.infinity,
                child: const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.error_outline, size: 48, color: Colors.grey),
                      SizedBox(height: 12),
                      Text(
                        'No data available',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Please try again later',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: AllPredictionsChartHeader(
                type: _chartType,
                level: _levelRange,
                metric: metric,
                color: predictionValueColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChartWithHeader(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.48,
      child: Stack(
        children: [
          Positioned.fill(
            top: 18,
            child: _buildChart(),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: AllPredictionsChartHeader(
                type: _chartType,
                level: _levelRange,
                metric: metric,
                color: predictionValueColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSpeechBubble() {
    String predictionValue, withoutTreatmentValue;

    if (chartType == ChartType.hba1c && bloodSugarData != null) {
      predictionValue = bloodSugarData!.onTreatmentOralDataRange.totalUp.toStringAsFixed(1);
      withoutTreatmentValue = bloodSugarData!.offTreatmentDataRange.totalUp.toStringAsFixed(1);
    } else if (chartType == ChartType.weight && weightData != null) {
      predictionValue = weightData!.onTreatmentOralDataRange.totalUp.toStringAsFixed(1);
      withoutTreatmentValue = weightData!.offTreatmentDataRange.totalUp.toStringAsFixed(1);
    } else {
      predictionValue = '';
      withoutTreatmentValue = '';
    }

    return SpeechBubble(
      predictionValue: predictionValue,
      withOutTreatmentValue: withoutTreatmentValue,
      metric: metric,
      predictionValueColor: predictionValueColor,
    );
  }

  Widget _buildChart() {
    List<PredictionEntity> offTreatment = [];
    List<PredictionEntity> onTreatmentOral = [];
    List<PredictionEntity> onTreatmentInjectable = [];
    double minY = 0, maxY = 100, interval = 10;
    String type = '';

    if (chartType == ChartType.hba1c && bloodSugarData != null) {
      offTreatment = bloodSugarData!.offTreatmentChartData.prediction;
      onTreatmentOral = bloodSugarData!.onTreatmentOralChartData.prediction;
      onTreatmentInjectable = bloodSugarData!.onTreatmentInjectableChartData.prediction;
      minY = bloodSugarData!.minY;
      maxY = bloodSugarData!.maxY;
      interval = bloodSugarData!.interval;
      type = 'Blood Sugar';
    } else if (chartType == ChartType.weight && weightData != null) {
      offTreatment = weightData!.offTreatmentChartData.prediction;
      onTreatmentOral = weightData!.onTreatmentOralChartData.prediction;
      onTreatmentInjectable = weightData!.onTreatmentInjectableChartData.prediction;
      minY = weightData!.minY;
      maxY = weightData!.maxY;
      interval = weightData!.interval;
      type = 'Weight';
    }

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: PredictionLineChart(
          offTreatmentData: offTreatment,
          onTreatmentOralData: onTreatmentOral,
          onTreatmentInjectableData: onTreatmentInjectable,
          onPointTap: onPointTap,
          offTreatmentColor: Colors.amber,
          onTreatmentOralColor: predictionValueColor,
          onTreatmentInjectableColor: Colors.purpleAccent,
          minY: minY,
          maxY: maxY,
          interval: interval,
          startDate: startDate,
          type: type,
        ),
      ),
    );
  }
}
