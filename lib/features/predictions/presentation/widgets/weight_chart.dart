// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:novo_app/features/predictions/presentation/widgets/prediction_line_chart.dart';
// import 'package:novo_app/features/predictions/presentation/widgets/tirnalge_container.dart';
//
// import '../../domain/entity/response_entity/prediction_chart_response_entity.dart';
// import '../bloc/weight_bloc/get_weight_treat_off_chart__bloc.dart';
//
// class WeightChart extends StatelessWidget {
//   final Map<String, dynamic> answers;
//   final Function(int index) onPointTap;
//   final bool showDataRange;
//
//   const WeightChart({
//     super.key,
//     required this.answers,
//     required this.onPointTap,
//     this.showDataRange = true,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<GetWeightChartDataBloc, GetWeightChartDataState>(
//       builder: (context, state) {
//         if (state is WeightChartFailure) {
//           return Center(child: Text('Error: ${state.message}'));
//         }
//         if (state is! WeightChartDataLoaded) {
//           return const Center(child: CircularProgressIndicator());
//         }
//         return _buildChartContent(state);
//       },
//     );
//   }
//
//   Widget _buildChartContent(WeightChartDataLoaded state) {
//     final actual = state.actualChartData.prediction;
//     final predicted = state.predictedChartData.prediction;
//
//     return Column(
//       children: [
//         if (showDataRange) ...[
//           SpeechBubble(
//             predictionValue:
//             "${state.predictedDataRange.totalLow.round()} - ${state.predictedDataRange.totalUp.round()}",
//             withOutTreatmentValue:
//             "${state.actualDataRange.totalLow.round()} - ${state.actualDataRange.totalUp.round()}",
//             metric: 'kg',
//             predictionValueColor: const Color.fromRGBO(38, 36, 135, 1),
//           ),
//           const SizedBox(height: 10),
//         ],
//         Card(
//           elevation: 4,
          // shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//           child: Padding(
//             padding: const EdgeInsets.all(16),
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
