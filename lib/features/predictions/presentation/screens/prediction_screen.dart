// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:novo_website/features/predictions/presentation/screens/prediction_chart_display.dart';
//
// import 'package:shared_preferences/shared_preferences.dart';
// import '../../../../core/constants/api_constants.dart';
// import '../../../../core/themes/theme_bloc.dart';
// import '../../../../core/themes/themes.dart';
// import '../../utils/date_utilis.dart';
// import '../bloc/blood_sugar_bloc/get_blood_sugar_chart_data_bloc.dart';
// import '../bloc/weight_bloc/get_weight_treat_off_chart__bloc.dart';
// import '../widgets/all_prediction_widget.dart';
// import '../widgets/custom_prediction_drop_box.dart';
// import '../widgets/prediction_app_bar.dart';
// import 'current_dose.dart';
//
// class PredictionScreen extends StatefulWidget {
//   final Map<String, dynamic> answers;
//
//   const PredictionScreen({
//     super.key,
//     required this.answers,
//   });
//
//   @override
//   State<PredictionScreen> createState() => _PredictionScreenState();
// }
//
// class _PredictionScreenState extends State<PredictionScreen> {
//   ChartType selectedType = ChartType.hba1c;
//
//   // Store BLoC states
//   BloodSugarChartLoaded? bloodSugarData;
//   WeightChartDataLoaded? weightData;
//
//   // Track loading and error states
//   bool isBloodSugarLoading = true;
//   bool isWeightLoading = true;
//   String? bloodSugarError;
//   String? weightError;
//
//   Map<String, dynamic> updatedAnswers = {};
//
//   // Store BLoC reference for safe access
//
//   @override
//   void initState() {
//     super.initState();
//
//     updatedAnswers = Map.from(widget.answers);
//
//     // Initialize the check
//     _loadChartData();
//   }
//
//   void _loadChartData() {
//     if (!mounted) return;
//
//     final ans = updatedAnswers;
//
//     // Reset states
//     setState(() {
//       isBloodSugarLoading = true;
//       isWeightLoading = true;
//       bloodSugarError = null;
//       weightError = null;
//     });
//
//     final double startingDose =
//         (ans['startingDose'] ?? ans['currentDose']).toDouble();
//
//     // Get the duration on current dose
//     final int currentDoseDurationWeeks = ans['doseDuration'] ?? 0;
//
//     // Get the start date
//     final String startDate =
//         ans['startDate'] ?? DateTime.now().toIso8601String();
//
//     // Request blood sugar data
//     context.read<GetBloodSugarChartDataBloc>().add(
//           GetBloodSugarChartData(
//               hba1cBaseline: ans['HbA1c'],
//               dose: ans['currentDose'],
//               forecastPeriod: 52,
//               weightBaseLine: ans['startWeight'],
//               yearOfBirth: ans['yearOfBirth'],
//               sex: ans['sex'],
//               conMeds: ans['conMeds'],
//               // diabetesDuration: ans['diagnosisYear'],
//               startingDose: startingDose,
//               startDate: startDate,
//               doseDuration: currentDoseDurationWeeks,
//               currentDoseStartDate: ans['currentDoseStartDate'].toString(),
//               selectedMedication: ans['selectedMedication']),
//         );
//
//     // Request weight data
//     context.read<GetWeightChartDataBloc>().add(
//           GetWeightChartData(
//               hba1cBaseline: ans['HbA1c'],
//               dose: ans['currentDose'],
//               forecastPeriod: 52,
//               weightBaseLine: ans['startWeight'],
//               yearOfBirth: ans['yearOfBirth'],
//               sex: ans['sex'],
//               conMeds: ans['conMeds'],
//               // diabetesDuration: ans['diagnosisYear'].toString(),
//               startingDose: startingDose,
//               startDate: startDate,
//               doseDuration: currentDoseDurationWeeks,
//               currentDoseStartDate: ans['currentDoseStartDate'].toString(),
//               selectedMedication: ans['selectedMedication']),
//         );
//   }
//
//   Future<void> _onRefresh() async {
//     _loadChartData();
//     // Adding a slight delay to make the refresh experience smoother
//     await Future.delayed(const Duration(milliseconds: 500));
//   }
//
//   void _handlePointTap(int index) {
//     print('Tapped point at index: $index');
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: PredictionAppBar(),
//       backgroundColor: Colors.white,
//       body: MultiBlocListener(
//         listeners: [
//           // Listen for blood sugar bloc state changes
//           BlocListener<GetBloodSugarChartDataBloc, GetBloodSugarChartDataState>(
//             listener: (context, state) {
//               if (state is BloodSugarChartLoaded) {
//                 if (mounted) {
//                   setState(() {
//                     bloodSugarData = state;
//                     isBloodSugarLoading = false;
//                   });
//                 }
//               } else if (state is BloodSugarChartFailure) {
//                 if (mounted) {
//                   setState(() {
//                     bloodSugarError = state.message;
//                     isBloodSugarLoading = false;
//                   });
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     SnackBar(
//                         content:
//                             Text("Blood Sugar Chart Error: ${state.message}")),
//                   );
//                 }
//               }
//             },
//           ),
//           // Listen for weight bloc state changes
//           BlocListener<GetWeightChartDataBloc, GetWeightChartDataState>(
//             listener: (context, state) {
//               if (state is WeightChartDataLoaded) {
//                 if (mounted) {
//                   setState(() {
//                     weightData = state;
//                     isWeightLoading = false;
//                   });
//                 }
//               } else if (state is WeightChartFailure) {
//                 if (mounted) {
//                   setState(() {
//                     weightError = state.message;
//                     isWeightLoading = false;
//                   });
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     SnackBar(
//                         content: Text("Weight Chart Error: ${state.message}")),
//                   );
//                 }
//               }
//             },
//           ),
//         ],
//         child: Builder(
//           builder: (context) {
//             final isLoading = (selectedType.isHba1c && isBloodSugarLoading) ||
//                 (selectedType.isWeight && isWeightLoading) ||
//                 (selectedType.isAll &&
//                     (isBloodSugarLoading || isWeightLoading));
//
//             if (isLoading) {
//               return const Center(child: CircularProgressIndicator());
//             }
//
//             return RefreshIndicator(
//               onRefresh: _onRefresh,
//               child: ListView(
//                 padding:
//                     const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
//                 physics: const AlwaysScrollableScrollPhysics(),
//                 children: [
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     children: [
//                       CustomDropdown(
//                         selectedItem: selectedType.label,
//                         onSelected: (String selectedLabel) {
//                           if (mounted) {
//                             setState(() {
//                               selectedType = ChartType.values
//                                   .firstWhere((e) => e.label == selectedLabel);
//                             });
//                           }
//                         },
//                       ),
//                       const SizedBox(height: 16),
//                       _buildChartContent(),
//                     ],
//                   ),
//                 ],
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
//
//   Widget _buildChartContent() {
//     if (selectedType.isAll) {
//       // For "All" view, we need both charts to have data
//       return AllPredictionWidget(
//         handlePointTap: _handlePointTap,
//         bloodSugarData: bloodSugarError != null ? null : bloodSugarData,
//         weightData: weightError != null ? null : weightData,
//         startDate: updatedAnswers['startDate'],
//       );
//     } else if (selectedType.isHba1c) {
//       // Pass null for bloodSugarData if there's an error
//       // The PredictionChartDisplay will handle the null case
//       return PredictionChartDisplay(
//         chartType: ChartType.hba1c,
//         onPointTap: _handlePointTap,
//         bloodSugarData: bloodSugarError != null ? null : bloodSugarData,
//         metric: '%',
//         startDate: updatedAnswers['startDate'],
//         answers: updatedAnswers,
//         predictionValueColor: const Color.fromRGBO(171, 44, 44, 1),
//       );
//     } else if (selectedType.isWeight) {
//       // Pass null for weightData if there's an error
//       // The PredictionChartDisplay will handle the null case
//       return PredictionChartDisplay(
//         chartType: ChartType.weight,
//         onPointTap: _handlePointTap,
//         weightData: weightError != null ? null : weightData,
//         metric: 'kg',
//         startDate: updatedAnswers['startDate'],
//         predictionValueColor: const Color.fromRGBO(38, 36, 135, 1),
//         answers: updatedAnswers,
//       );
//     }
//
//     // This should not happen, but as a fallback
//     return const Center(child: Text('No chart type selected'));
//   }
// }
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:novo_website/features/predictions/presentation/screens/prediction_chart_display.dart';

import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/themes/theme_bloc.dart';
import '../../../../core/themes/themes.dart';
import '../../utils/date_utilis.dart';
import '../bloc/blood_sugar_bloc/get_blood_sugar_chart_data_bloc.dart';
import '../bloc/weight_bloc/get_weight_treat_off_chart__bloc.dart';
import '../widgets/all_prediction_widget.dart';
import '../widgets/custom_prediction_drop_box.dart';
import '../widgets/prediction_app_bar.dart';
import 'current_dose.dart';

class PredictionScreen extends StatefulWidget {
  final Map<String, dynamic> answers;

  const PredictionScreen({
    super.key,
    required this.answers,
  });

  @override
  State<PredictionScreen> createState() => _PredictionScreenState();
}

class _PredictionScreenState extends State<PredictionScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Store BLoC states
  BloodSugarChartLoaded? bloodSugarData;
  WeightChartDataLoaded? weightData;

  // Track loading and error states
  bool isBloodSugarLoading = true;
  bool isWeightLoading = true;
  String? bloodSugarError;
  String? weightError;

  Map<String, dynamic> updatedAnswers = {};

  @override
  void initState() {
    super.initState();

    // Initialize TabController with 3 tabs
    _tabController = TabController(length: 3, vsync: this);

    updatedAnswers = Map.from(widget.answers);

    // Initialize the check
    _loadChartData();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _loadChartData() {
    if (!mounted) return;

    final ans = updatedAnswers;

    // Reset states
    setState(() {
      isBloodSugarLoading = true;
      isWeightLoading = true;
      bloodSugarError = null;
      weightError = null;
    });

    final double startingDose =
        (ans['startingDose'] ?? ans['currentDose']).toDouble();

    // Get the duration on current dose
    final int currentDoseDurationWeeks = ans['doseDuration'] ?? 0;

    // Get the start date
    final String startDate =
        ans['startDate'] ?? DateTime.now().toIso8601String();
    print("answer ===> $ans");
    // Request blood sugar data
    context.read<GetBloodSugarChartDataBloc>().add(
          GetBloodSugarChartData(
              hba1cBaseline: ans['HbA1c'],
              dose: 0,
              //ans['currentDose'],
              forecastPeriod: 52,
              weightBaseLine: ans['startWeight'],
              yearOfBirth: ans['yearOfBirth'],
              sex: ans['sex'],
              conMeds: ans['conMeds'],
              // diabetesDuration: ans['diagnosisYear'],
              startingDose: startingDose,
              startDate: startDate,
              doseDuration: 0,
              //currentDoseDurationWeeks,
              currentDoseStartDate: ans['currentDoseStartDate'].toString(),
              selectedMedication: ans['selectedMedication']),
        );

    // Request weight data
    context.read<GetWeightChartDataBloc>().add(
          GetWeightChartData(
              hba1cBaseline: ans['HbA1c'],
              dose: 0,
              //ans['currentDose'],
              forecastPeriod: 52,
              weightBaseLine: ans['startWeight'],
              yearOfBirth: ans['yearOfBirth'],
              sex: ans['sex'],
              conMeds: ans['conMeds'],
              // diabetesDuration: ans['diagnosisYear'].toString(),
              startingDose: startingDose,
              startDate: startDate,
              doseDuration: 0,
              //currentDoseDurationWeeks,
              currentDoseStartDate: ans['currentDoseStartDate'].toString(),
              selectedMedication: ans['selectedMedication']),
        );
  }

  Future<void> _onRefresh() async {
    _loadChartData();
    // Adding a slight delay to make the refresh experience smoother
    await Future.delayed(const Duration(milliseconds: 500));
  }

  void _handlePointTap(int index) {
    print('Tapped point at index: $index');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PredictionAppBar(),
      backgroundColor: Colors.white,
      body: MultiBlocListener(
        listeners: [
          // Listen for blood sugar bloc state changes
          BlocListener<GetBloodSugarChartDataBloc, GetBloodSugarChartDataState>(
            listener: (context, state) {
              if (state is BloodSugarChartLoaded) {
                if (mounted) {
                  setState(() {
                    bloodSugarData = state;
                    isBloodSugarLoading = false;
                  });
                }
              } else if (state is BloodSugarChartFailure) {
                print("BloodSugarChartFailure ==> $state");
                if (mounted) {
                  setState(() {
                    bloodSugarError = state.message;
                    isBloodSugarLoading = false;
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                        content:
                            Text("Blood Sugar Chart Error: ${state.message}")),
                  );
                }
              }
            },
          ),
          // Listen for weight bloc state changes
          BlocListener<GetWeightChartDataBloc, GetWeightChartDataState>(
            listener: (context, state) {
              if (state is WeightChartDataLoaded) {
                if (mounted) {
                  setState(() {
                    weightData = state;
                    isWeightLoading = false;
                  });
                }
              } else if (state is WeightChartFailure) {
                if (mounted) {
                  setState(() {
                    weightError = state.message;
                    isWeightLoading = false;
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                        content: Text("Weight Chart Error: ${state.message}")),
                  );
                }
              }
            },
          ),
        ],
        child: Column(
          children: [
            // Custom Tab Bar
            // Container(
            //   margin: const EdgeInsets.all(16),
            //   decoration: BoxDecoration(
            //     color: Colors.grey[100],
            //     borderRadius: BorderRadius.circular(25),
            //   ),
            //   child: TabBar(
            //     controller: _tabController,
            //     indicator: BoxDecoration(
            //       color: Colors.blue[600],
            //       borderRadius: BorderRadius.circular(25),
            //     ),
            //     indicatorSize: TabBarIndicatorSize.tab,
            //     dividerColor: Colors.transparent,
            //     labelColor: Colors.white,
            //     unselectedLabelColor: Colors.grey[600],
            //     labelStyle: const TextStyle(
            //       fontSize: 14,
            //       fontWeight: FontWeight.w600,
            //     ),
            //     unselectedLabelStyle: const TextStyle(
            //       fontSize: 14,
            //       fontWeight: FontWeight.w500,
            //     ),
            //     tabs: [
            //       Tab(
            //         child: Container(
            //           alignment: Alignment.center,
            //           child: const Text("Blood Sugar"),
            //         ),
            //       ),
            //       Tab(
            //         child: Container(
            //           alignment: Alignment.center,
            //           child: const Text("Weight"),
            //         ),
            //       ),
            //       Tab(
            //         child: Container(
            //           alignment: Alignment.center,
            //           child: const Text("All Predictions"),
            //         ),
            //       ),
            //     ],
            //   ),
            // ),
            // Tab Bar View
            Container(
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(25),
              ),
              child: TabBar(
                controller: _tabController,
                splashFactory: NoSplash.splashFactory,
                // Removes splash effect
                overlayColor: MaterialStateProperty.all(Colors.transparent),
                // Removes hover overlay
                indicator: BoxDecoration(
                  color: Color(0xFF0F2B7A),
                  borderRadius: BorderRadius.circular(25),
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: Colors.transparent,
                labelColor: Colors.white,
                unselectedLabelColor: Colors.grey[600],
                labelStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
                unselectedLabelStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                tabs: [
                  Tab(
                    child: Container(
                      alignment: Alignment.center,
                      child: const Text("Blood Sugar"),
                    ),
                  ),
                  Tab(
                    child: Container(
                      alignment: Alignment.center,
                      child: const Text("Weight"),
                    ),
                  ),
                  Tab(
                    child: Container(
                      alignment: Alignment.center,
                      child: const Text("All Predictions"),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildBloodSugarTab(),
                  _buildWeightTab(),
                  _buildAllPredictionsTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBloodSugarTab() {
    if (isBloodSugarLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return RefreshIndicator(
      onRefresh: _onRefresh,
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          PredictionChartDisplay(
            chartType: ChartType.hba1c,
            onPointTap: _handlePointTap,
            bloodSugarData: bloodSugarError != null ? null : bloodSugarData,
            metric: '%',
            startDate: updatedAnswers['startDate'],
            answers: updatedAnswers,
            predictionValueColor: const Color.fromRGBO(171, 44, 44, 1),
          ),
        ],
      ),
    );
  }

  Widget _buildWeightTab() {
    if (isWeightLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return RefreshIndicator(
      onRefresh: _onRefresh,
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          PredictionChartDisplay(
            chartType: ChartType.weight,
            onPointTap: _handlePointTap,
            weightData: weightError != null ? null : weightData,
            metric: 'kg',
            startDate: updatedAnswers['startDate'],
            predictionValueColor: const Color.fromRGBO(38, 36, 135, 1),
            answers: updatedAnswers,
          ),
        ],
      ),
    );
  }

  Widget _buildAllPredictionsTab() {
    final isLoading = isBloodSugarLoading || isWeightLoading;

    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return RefreshIndicator(
      onRefresh: _onRefresh,
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          AllPredictionWidget(
            handlePointTap: _handlePointTap,
            bloodSugarData: bloodSugarError != null ? null : bloodSugarData,
            weightData: weightError != null ? null : weightData,
            startDate: updatedAnswers['startDate'],
          ),
        ],
      ),
    );
  }
}
