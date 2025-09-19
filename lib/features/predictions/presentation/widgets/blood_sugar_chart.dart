// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:novo_app/features/predictions/presentation/widgets/prediction_line_chart.dart';
// import 'package:novo_app/features/predictions/presentation/widgets/tirnalge_container.dart';
// import '../bloc/blood_sugar_bloc/get_blood_sugar_chart_data_bloc.dart';
//
// class BloodSugarDataChart extends StatelessWidget {
//   final Map<String, dynamic> answers;
//   final Function(int index) onPointTap;
//   final bool showDataRange;
//
//   const BloodSugarDataChart({
//     super.key,
//     required this.answers,
//     required this.onPointTap,
//     this.showDataRange = true,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<GetBloodSugarChartDataBloc, GetBloodSugarChartDataState>(
//       builder: (context, state) {
//         switch (state) {
//           case BloodSugarChartLoading():
//             return const Center(child: CircularProgressIndicator());
//
//           case BloodSugarChartLoaded():
//             return _buildChartContent(state);
//
//           case BloodSugarChartFailure():
//             return Center(child: Text('Error: ${state.message}'));
//
//           default:
//             return const SizedBox.shrink();
//         }
//       },
//     );
//   }
//
//   Widget _buildChartContent(BloodSugarChartLoaded state) {
//     final actual = state.actualChartData.prediction;
//     final predicted = state.predictedChartData.prediction;
//
//     return Column(
//       children: [
//         if (showDataRange)...[    SpeechBubble(
//           predictionValue: "${state.predictedDataRange.totalLow.round()} - ${state.predictedDataRange.totalUp.round()}",
//           withOutTreatmentValue: "${state.actualDataRange.totalLow.round()} - ${state.actualDataRange.totalUp.round()}",
//           metric: 'mmol/mg',
//           predictionValueColor: const Color.fromRGBO(171, 44, 44, 1),
//         ),
//           const SizedBox(height: 10),],
//         Card(
//           elevation: 4,
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//           child: Padding(
//             padding: const EdgeInsets.fromLTRB(8, 14, 8, 16),
//             child: PredictionLineChart(
//               actualData: actual,
//               predictedData: predicted,
//               onPointTap: onPointTap,
//               line1Color: Colors.amber,
//               line2Color: const Color.fromRGBO(171, 44, 44, 1),
//               minY: state.minY,
//               maxY: state.maxY,
//               interval: state.interval,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
