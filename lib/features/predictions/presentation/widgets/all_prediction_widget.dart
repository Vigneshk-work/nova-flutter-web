// File: all_prediction_widget.dart
import 'package:flutter/material.dart';
import 'package:novo_website/features/predictions/presentation/bloc/blood_sugar_bloc/get_blood_sugar_chart_data_bloc.dart';
import 'package:novo_website/features/predictions/presentation/bloc/weight_bloc/get_weight_treat_off_chart__bloc.dart';
import 'package:novo_website/features/predictions/presentation/widgets/prediction_line_chart.dart';

import '../../domain/entity/response_entity/prediction_chart_response_entity.dart';
import 'all_predictions_chart_header.dart';

class AllPredictionWidget extends StatelessWidget {
  final Function(int index) handlePointTap;
  final BloodSugarChartLoaded? bloodSugarData;
  final WeightChartDataLoaded? weightData;
  final String startDate;

  const AllPredictionWidget({
    super.key,
    required this.handlePointTap,
    required this.bloodSugarData,
    required this.weightData, required this.startDate,
  });

  bool get hasBloodSugarData => bloodSugarData != null;
  bool get hasWeightData => weightData != null;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        hasBloodSugarData
            ? _buildBloodSugarChart(context)
            : _buildNoDataCard(context, 'Blood Sugar', const Color.fromRGBO(171, 44, 44, 1)),
        const SizedBox(height: 24),
        hasWeightData
            ? _buildWeightChart(context)
            : _buildNoDataCard(context, 'Weight', const Color.fromRGBO(38, 36, 135, 1)),
      ],
    );
  }

  Widget _buildNoDataCard(BuildContext context, String type, Color headerColor) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.48,
      child: Stack(
        children: [
          Positioned.fill(
            top: 18,
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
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
                type: type,
                level: 'N/A',
                metric: type == 'Blood Sugar' ? '%' : 'kg',
                color: headerColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBloodSugarChart(BuildContext context) {
    final levelRange = '${bloodSugarData!.onTreatmentOralDataRange.totalLow.round()} - ${bloodSugarData!.onTreatmentOralDataRange.totalUp.round()}';

    return _buildChartSection(
      context: context,
      type: 'Blood Sugar',
      level: levelRange,
      metric: '%',
      headerColor: const Color.fromRGBO(171, 44, 44, 1),
      chartWidget: _buildChartContent(
        offTreatment: bloodSugarData!.offTreatmentChartData.prediction,
        onTreatmentOral: bloodSugarData!.onTreatmentOralChartData.prediction,
        onTreatmentInjectable: bloodSugarData!.onTreatmentInjectableChartData.prediction,
        minY: bloodSugarData!.minY,
        maxY: bloodSugarData!.maxY,
        interval: bloodSugarData!.interval,
        offTreatmentColor: Colors.amber,
        onTreatmentOralColor: const Color.fromRGBO(171, 44, 44, 1),
        onTreatmentInjectableColor: Colors.purpleAccent,
        startDate: startDate,
        type: 'Blood Sugar',
      ),
    );
  }

  Widget _buildWeightChart(BuildContext context) {
    final levelRange = '${weightData!.onTreatmentOralDataRange.totalLow.round()} - ${weightData!.onTreatmentOralDataRange.totalUp.round()}';

    return _buildChartSection(
      context: context,
      type: 'Weight',
      level: levelRange,
      metric: 'kg',
      headerColor: const Color.fromRGBO(38, 36, 135, 1),
      chartWidget: _buildChartContent(
        offTreatment: weightData!.offTreatmentChartData.prediction,
        onTreatmentOral: weightData!.onTreatmentOralChartData.prediction,
        onTreatmentInjectable: weightData!.onTreatmentInjectableChartData.prediction,
        minY: weightData!.minY,
        maxY: weightData!.maxY,
        interval: weightData!.interval,
        offTreatmentColor: Colors.amber,
        onTreatmentOralColor: const Color.fromRGBO(38, 36, 135, 1),
        onTreatmentInjectableColor: Colors.purpleAccent,
        startDate: startDate,
        type: 'Weight',
      ),
    );
  }

  Widget _buildChartSection({
    required BuildContext context,
    required String type,
    required String level,
    required String metric,
    required Color headerColor,
    required Widget chartWidget,
  }) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.48,
      child: Stack(
        children: [
          Positioned.fill(
            top: 18,
            child: chartWidget,
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: AllPredictionsChartHeader(
                type: type,
                level: level,
                metric: metric,
                color: headerColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChartContent({
    required List<PredictionEntity> offTreatment,
    required List<PredictionEntity> onTreatmentOral,
    required List<PredictionEntity> onTreatmentInjectable,
    required double minY,
    required double maxY,
    required double interval,
    required Color offTreatmentColor,
    required Color onTreatmentOralColor,
    required Color onTreatmentInjectableColor,
    required String startDate,
    required String type,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: PredictionLineChart(
          offTreatmentData: offTreatment,
          onTreatmentOralData: onTreatmentOral,
          onTreatmentInjectableData: onTreatmentInjectable,
          onPointTap: handlePointTap,
          offTreatmentColor: offTreatmentColor,
          onTreatmentOralColor: onTreatmentOralColor,
          onTreatmentInjectableColor: onTreatmentInjectableColor,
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