// import 'package:flutter/material.dart';
// import 'package:novo_website/features/predictions/presentation/bloc/predictions_bloc/prediction_bloc.dart';


// class PredictionDetailsScreen extends StatefulWidget {

//   const PredictionDetailsScreen({
//     Key? key,
//   }) : super(key: key);

//   @override
//   State<PredictionDetailsScreen> createState() =>
//       _PredictionDetailsScreenState();
// }

// class _PredictionDetailsScreenState extends State<PredictionDetailsScreen> {

//   double? latestWeight;
//   double? latestHbA1c;

//   @override
//   void initState() {
//     super.initState();
//     context
//         .read<PredictionBloc>()
//         .add(GetPredictionByPatientIdEvent(patientId: widget.patientId));
    
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _refreshDiaryData();
//     });

//     _getLatestDataFromDiaryBloc();
//   }


//   void _getLatestDataFromDiaryBloc() {
//     final diaryState = context.read<DiaryBloc>().state;
//     if (diaryState is DiaryLoaded) {
//       setState(() {
//         latestWeight = _getLatestWeightFromDiary(diaryState.diaryData.weightEntries);
//         latestHbA1c = _getLatestHbA1cFromDiary(diaryState.diaryData.hba1cEntries);

//       });
//     }
//   }


// Future<void> _refreshDiaryData() async {
//   try {
//     final SharedPreferencesService sharedPreferencesService = SharedPreferencesService();
//     final userDetails = await sharedPreferencesService.loadUserStart();
//     final patientId = userDetails?.patientId.toString();

//     if (patientId != null) {
//       // Trigger diary bloc to fetch fresh data
//       context.read<DiaryBloc>().add(GetDiaryDataEvent(
//         patientId: patientId,
//         logUpdatedAt: '2024-12-21T06:36:35Z',
//       ));
//     }
//   } catch (e) {
//     debugPrint('Error refreshing diary data: $e');
//   }
// }


// void _updateLatestValuesFromDiary(DiaryDataEntity diaryData) {
//   setState(() {
//     latestWeight = _getLatestWeightFromDiary(diaryData.weightEntries);
//     latestHbA1c = _getLatestHbA1cFromDiary(diaryData.hba1cEntries);
//   });
// }


//   void _loadChartData(PredictionModel prediction) {
//     final double startingDose =
//         (prediction.rybelsusTreatmentStartingDose ?? prediction.currentDose)
//             .toDouble();

//     // Get the duration on current dose
//     final int currentDoseDurationWeeks = CustomDateUtils.calculateWeeksBetween(
//         prediction.currentDoseStartDate ?? DateTime.now());

//     // Get the start date
//     // final String startDate =
//     //     prediction ?? DateTime.now().toIso8601String();


//         List<Map<String, dynamic>> medicationLogs = [];
//         final medicationState = context.read<MedicationBloc>().state;
//         if (medicationState is MedicationLoaded) {
//           medicationLogs = medicationState.medicationLogs
//               .map((log) => log.data)
//               .toList();
//         }
//     // Request blood sugar chart data
//     context.read<GetBloodSugarChartDataBloc>().add(
//           GetBloodSugarChartData(
//               hba1cBaseline: prediction.bloodSugarLevel,
//               dose: prediction.currentDose,
//               forecastPeriod: 52,
//               weightBaseLine: prediction.weight,
//               yearOfBirth: prediction.yearOfBirth,
//               sex: prediction.sex,
//               conMeds: prediction.noOfSupplementaryMedications,
//               // diabetesDuration: prediction.diagnosedYear.toString(),
//               startingDose: startingDose,
//               doseDuration: currentDoseDurationWeeks,
//               currentDoseStartDate: prediction.currentDoseStartDate.toString(),
//               medicationLogs: medicationLogs),

//         );

//     // Request weight chart data
//     context.read<GetWeightChartDataBloc>().add(
//           GetWeightChartData(
//               hba1cBaseline: prediction.bloodSugarLevel,
//               dose: prediction.currentDose,
//               forecastPeriod: 52,
//               weightBaseLine: prediction.weight,
//               yearOfBirth: prediction.yearOfBirth,
//               sex: prediction.sex,
//               conMeds: prediction.noOfSupplementaryMedications,
//               // diabetesDuration: prediction.diagnosedYear.toString(),
//               startingDose: startingDose,
//               doseDuration: currentDoseDurationWeeks,
//               currentDoseStartDate: prediction.currentDoseStartDate.toString(),
//               medicationLogs: medicationLogs),
//         );
//   }


//   double? _getLatestWeightFromDiary(List<WeightEntry> weightEntries) {
//     if (weightEntries.isEmpty) return null;
    
//     // Sort by date descending and get the first (latest) entry
//     final sortedEntries = List<WeightEntry>.from(weightEntries)
//       ..sort((a, b) => b.date.compareTo(a.date));
    
//     return sortedEntries.first.weight;
//   }

//   double? _getLatestHbA1cFromDiary(List<HbA1cEntry> hba1cEntries) {
//     if (hba1cEntries.isEmpty) return null;
    
//     // Sort by date descending and get the first (latest) entry
//     final sortedEntries = List<HbA1cEntry>.from(hba1cEntries)
//       ..sort((a, b) => b.date.compareTo(a.date));
    
//     return sortedEntries.first.hba1c;
//   }


// Future<void> _navigateToWeightEdit(
//   BuildContext context,
//   PredictionModel prediction,
//   int patientId,
//   bool isBaseLine,
// ) async {
//   // Create a temporary map to store answers
//   Map<String, dynamic> answers = {
//     'startWeight': isBaseLine 
//         ? prediction.weight 
//         : (latestWeight ?? prediction.weight),
//   };

//   // Create necessary form key and focus node
//   final GlobalKey<FormState> weightFormKey = GlobalKey<FormState>();
//   final FocusNode startWeightFocusNode = FocusNode();

//   // Determine dark mode status
//   final isDarkMode =
//       context.read<ThemeBloc>().state.themeData == AppThemes.darkTheme;

//   // Track if the form is valid for enabling the button
//   bool isFormValid = true; // Set initially to true since we start with valid data

//   final weightResult = await Navigator.push(
//     context,
//     MaterialPageRoute(
//       builder: (context) => BlocProvider.value(
//         value: BlocProvider.of<PredictionBloc>(context),
//         child: StatefulBuilder(
//           builder: (context, setState) => Scaffold(
//             appBar: AppBar(
//               backgroundColor: const Color(0xFF0F2B7A),
//               elevation: 0,
//               iconTheme: const IconThemeData(color: Colors.white),
//               leading: IconButton(
//                 icon: const Icon(Icons.arrow_back, color: Colors.white),
//                 onPressed: () => Navigator.pop(context, false),
//               ),
//               title: Text(
//                 isBaseLine ? 'Update Baseline Weight' : 'Update Current Weight',
//                 style: TextStyle(color: Colors.white),
//               ),
//               centerTitle: true,
//             ),
//             body: QuestionWeightScreen(
//               isDarkMode: isDarkMode,
//               answers: answers,
//               onAnswerChanged: (newAnswers) {
//                 setState(() {
//                   answers.addAll(newAnswers);
//                   isFormValid = answers['startWeight'] != null;
//                 });
//               },
//               isEdit: true,
//               onNext: () {
//                 // Validate the form before proceeding
//                 if (weightFormKey.currentState!.validate()) {
//                   Navigator.pop(context, true); // Pop with success result
//                 }
//               },
//               formKey: weightFormKey,
//               startWeightFocusNode: startWeightFocusNode,
//             ),
//           ),
//         ),
//       ),
//     ),
//   );

//   // If changes were confirmed, update the prediction
//   if (weightResult == true) {
//     final newWeightValue = answers['startWeight'];

//     if (newWeightValue != null) {
//       if (isBaseLine) {
//         // Handle baseline weight update
//         // Save weight data with treatment start date
//         context.read<PredictionBloc>().add(
//           SaveWeightDataEvent(
//             patientId: patientId,
//             weight: newWeightValue.toDouble(),
//             logDate: prediction.rybelsusTreatmentStartDate?.toIso8601String() ?? DateTime.now().toIso8601String(),
//           ),
//         );

//         // Update the prediction model for baseline weight
//         final updatedPrediction = PredictionModel(
//           id: prediction.id,
//           patientId: prediction.patientId,
//           bloodSugarLevel: prediction.bloodSugarLevel,
//           diagnosedMonth: prediction.diagnosedMonth ?? 0,
//           diagnosedYear: prediction.diagnosedYear,
//           medicine: prediction.medicine,
//           currentDose: prediction.currentDose,
//           noOfSupplementaryMedications: prediction.noOfSupplementaryMedications,
//           weight: newWeightValue, // Update baseline weight in prediction
//           sex: prediction.sex,
//           rybelsusTreatmentStartMonth: prediction.rybelsusTreatmentStartMonth,
//           rybelsusTreatmentStartYear: prediction.rybelsusTreatmentStartYear,
//           rybelsusTreatmentStartingDose: prediction.rybelsusTreatmentStartingDose,
//           yearOfBirth: prediction.yearOfBirth,
//           currentDoseStartDate: prediction.currentDoseStartDate,
//           rybelsusTreatmentStartDate: prediction.rybelsusTreatmentStartDate,
//         );

//         // Update prediction for baseline weight
//         context.read<PredictionBloc>().add(
//           UpdatePredictionEvent(
//             id: prediction.id ?? 0,
//             request: updatedPrediction,
//           ),
//         );
//       } else {
//         // Handle current weight update
//         // Only save weight data with current date - no prediction update needed
//         context.read<PredictionBloc>().add(
//           SaveWeightDataEvent(
//             patientId: patientId,
//             weight: newWeightValue.toDouble(),
//             logDate: DateTime.now().toIso8601String(), // Use current date for current weight
//           ),
//         );

//       }
//     }
//   }
// }


// Future<void> _navigateToBloodSugarEdit(
//   BuildContext context,
//   PredictionModel prediction,
//   bool isBaseLine, // Add this parameter to distinguish baseline from current
// ) async {
//   // Create a temporary map to store answers
//   Map<String, dynamic> answers = {
//     'HbA1c': isBaseLine 
//         ? prediction.bloodSugarLevel 
//         : (latestHbA1c ?? prediction.bloodSugarLevel),
//   };

//   // Create necessary form key and focus node
//   final GlobalKey<FormState> bloodSugarFormKey = GlobalKey<FormState>();
//   final FocusNode a1cFocusNode = FocusNode();

//   // Determine dark mode status
//   final isDarkMode =
//       context.read<ThemeBloc>().state.themeData == AppThemes.darkTheme;

//   // Track if changes were made and if the form is valid for enabling the button
//   bool isFormValid = true; // Set initially to true since we start with valid data

//   final bloodSugarResult = await Navigator.push(
//     context,
//     MaterialPageRoute(
//       builder: (context) => BlocProvider.value(
//         value: BlocProvider.of<PredictionBloc>(context),
//         child: StatefulBuilder(
//           builder: (context, setState) => Scaffold(
//             appBar: AppBar(
//               backgroundColor: const Color(0xFF0F2B7A),
//               elevation: 0,
//               iconTheme: const IconThemeData(color: Colors.white),
//               leading: IconButton(
//                 icon: const Icon(Icons.arrow_back, color: Colors.white),
//                 onPressed: () => Navigator.pop(context, false),
//               ),
//               title: Text(
//                 isBaseLine ? 'Update Baseline HbA1c' : 'Update Current HbA1c',
//                 style: TextStyle(color: Colors.white),
//               ),
//               centerTitle: true,
//             ),
//             body: BloodSugarScreen(
//               isDarkMode: isDarkMode,
//               answers: answers,
//               onAnswersChanged: (newAnswers) {
//                 setState(() {
//                   answers = newAnswers;
//                   isFormValid = newAnswers['HbA1c'] != null;
//                 });
//               },
//               isEdit: true,
//               onNext: () {
//                 // Validate the form before proceeding
//                 if (bloodSugarFormKey.currentState!.validate()) {
//                   Navigator.pop(context, true); // Pop with success result
//                 }
//               },
//               formKey: bloodSugarFormKey,
//               a1cFocusNode: a1cFocusNode,
//             ),
//           ),
//         ),
//       ),
//     ),
//   );

//   // If changes were confirmed, update the prediction
//   if (bloodSugarResult == true) {
//     final newHbA1cValue = answers['HbA1c'];

//     if (newHbA1cValue != null) {
//       if (isBaseLine) {
//         // Handle baseline HbA1c update
//         // Save HbA1c data with treatment start date
//         context.read<PredictionBloc>().add(
//           SaveHbA1cDataEvent(
//             patientId: widget.patientId,
//             hba1c: newHbA1cValue.toDouble(),
//             logDate: prediction.rybelsusTreatmentStartDate?.toIso8601String() ?? DateTime.now().toIso8601String(),
//           ),
//         );

//         // Update the prediction model for baseline HbA1c
//         final updatedPrediction = PredictionModel(
//           id: prediction.id,
//           patientId: prediction.patientId,
//           bloodSugarLevel: newHbA1cValue, // Update baseline HbA1c in prediction
//           diagnosedMonth: prediction.diagnosedMonth ?? 0,
//           diagnosedYear: prediction.diagnosedYear,
//           medicine: prediction.medicine,
//           currentDose: prediction.currentDose,
//           noOfSupplementaryMedications: prediction.noOfSupplementaryMedications,
//           weight: prediction.weight,
//           sex: prediction.sex,
//           rybelsusTreatmentStartMonth: prediction.rybelsusTreatmentStartMonth,
//           rybelsusTreatmentStartYear: prediction.rybelsusTreatmentStartYear,
//           rybelsusTreatmentStartingDose: prediction.rybelsusTreatmentStartingDose,
//           yearOfBirth: prediction.yearOfBirth,
//           currentDoseStartDate: prediction.currentDoseStartDate,
//           rybelsusTreatmentStartDate: prediction.rybelsusTreatmentStartDate,
//         );

//         // Update prediction for baseline HbA1c
//         context.read<PredictionBloc>().add(
//           UpdatePredictionEvent(
//             id: prediction.id ?? 0,
//             request: updatedPrediction,
//           ),
//         );
//       } else {
//         // Handle current HbA1c update
//         // Only save HbA1c data with current date - no prediction update needed
//         context.read<PredictionBloc>().add(
//           SaveHbA1cDataEvent(
//             patientId: widget.patientId,
//             hba1c: newHbA1cValue.toDouble(),
//             logDate: DateTime.now().toIso8601String(), // Use current date for current HbA1c
//           ),
//         );

//       }
//     }
//   }
// }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 1,
//         centerTitle: true,
//         title: const Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(Icons.health_and_safety, color: Colors.indigo),
//             SizedBox(width: 8),
//             Text(
//               'Patient Details',
//               style:
//                   TextStyle(color: Colors.indigo, fontWeight: FontWeight.bold),
//             ),
//           ],
//         ),
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.indigo),
//           onPressed: () => Navigator.pop(context),
//         ),
//       ),
//       backgroundColor: Colors.grey[100],
//       body: MultiBlocListener(
//         listeners: [

//           BlocListener<PredictionBloc, PredictionState>(
//             listener: (context, state) {
//               if (state is PredictionUpdateSuccess) {
//                 // We need to wait for the new data to be fetched after update
//               } else if (state is UpdatedPrediction) {
//                 // After getting updated prediction details, load chart data
//                 _loadChartData(state.prediction);
//               }else if (state is WeightSaveSuccess) {
//               // Weight saved successfully - now refresh diary data
//               // ScaffoldMessenger.of(context).showSnackBar(
//               //   const SnackBar(content: Text('Weight updated successfully')),
//               // );
//               // Refresh diary data to get the latest entries
//               _refreshDiaryData();
//             } else if (state is HbA1cSaveSuccess) {
//               // HbA1c saved successfully - now refresh diary data
//               // ScaffoldMessenger.of(context).showSnackBar(
//               //   const SnackBar(content: Text('HbA1c updated successfully')),
//               // );
//               // Refresh diary data to get the latest entries
//               _refreshDiaryData();
//             } else if (state is WeightSaveError) {
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(content: Text('Error saving weight: ${state.message}')),
//               );
//             } else if (state is HbA1cSaveError) {
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(content: Text('Error saving HbA1c: ${state.message}')),
//               );
//             }
//             },
//           ),

//           BlocListener<DiaryBloc, DiaryState>(
//           listener: (context, state) {
//             if (state is DiaryLoaded) {
//               // Update the latest values when diary data is refreshed
//               _updateLatestValuesFromDiary(state.diaryData);
//             } else if (state is DiaryError) {
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(content: Text('Error loading diary data: ${state.message}')),
//               );
//             }
//           },
//         ),
//         ],
//         child: BlocBuilder<PredictionBloc, PredictionState>(
//           builder: (context, state) {
//             if (state is PredictionLoading) {
//               return const Center(child: CircularProgressIndicator());
//             } else if (state is PredictionError) {
//               return Center(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     const Icon(Icons.error_outline,
//                         color: Colors.red, size: 48),
//                     const SizedBox(height: 16),
//                     Center(
//                       child: Text(
//                         state.message,
//                         style: const TextStyle(color: Colors.red),
//                         textAlign: TextAlign.center,
//                       ),
//                     ),
//                     const SizedBox(height: 16),
//                   ],
//                 ),
//               );
//             } else if (state is PredictionDetailsSuccess) {
//               final prediction = state.prediction;
//               return SingleChildScrollView(
//                 padding: const EdgeInsets.all(16),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.stretch,
//                   children: [
//                     _buildHeader('Diabetes'),
//                     _buildInfoCard(
//                       [
//                         InfoRow(label: 'Diabetes type:', value: '2'),
//                         InfoRow(
//                           label: 'Diagnosed:',
//                           value: prediction.diagnosedMonth != null
//                               ? "${CustomDateUtils.getMonthName(prediction.diagnosedMonth ?? -1)} ${prediction.diagnosedYear.toString()}"
//                               : prediction.diagnosedYear.toString(),
//                           editable: true,
//                           onEdit: () => _navigateToDiagnosisDateEdit(
//                             context,
//                             prediction,
//                           ),
//                         ),
//                         InfoRow(
//                           label: 'Baseline HbA1c:',
//                           value: prediction.bloodSugarLevel.toString(),
//                           unit: '%',
//                           editable: true,
//                           onEdit: () => _navigateToBloodSugarEdit(
//                             context,
//                             prediction,
//                             true
//                           ),
//                         ),

//                         InfoRow(
//                           label: 'Current HbA1c:',
//                           value: latestHbA1c?.toString() ?? prediction.bloodSugarLevel.toString(),
//                           unit: '%',
//                           editable: true,
//                           onEdit: () => _navigateToBloodSugarEdit(
//                             context,
//                             prediction,
//                             false
                            
//                           ),
//                         ),
//                         InfoRow(
//                           label: 'Rybelsus Start Date:',
//                           value: prediction.rybelsusTreatmentStartDate != null
//                               ? "${CustomDateUtils.formatDate(prediction.rybelsusTreatmentStartDate.toString())}"
//                               : 'Not specified',
//                           editable: true,
//                           onEdit: () => _navigateToRybelsusStartingDoseEdit(
//                               context, prediction, true),
//                         ),
//                         InfoRow(
//                           label: 'Starting Dose:',
//                           value: prediction.rybelsusTreatmentStartingDose
//                                   ?.toStringAsFixed(0) ??
//                               "Not specified",
//                           unit: 'mg',
//                           editable: true,
//                           onEdit: () => _navigateToRybelsusStartingDoseEdit(
//                               context, prediction, false),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 24),
//                     _buildHeader('Dimensions'),
//                     _buildInfoCard(
//                       [
//                         // InfoRow(label: 'Height:', value: 'NA', unit: 'cm'),
//                         InfoRow(
//                           label: 'Baseline Weight:',
//                           value: prediction.weight.toString(),
//                           unit: 'kg',
//                           editable: true,
//                           onEdit: () =>
//                               _navigateToWeightEdit(context, prediction, widget.patientId, true),
//                         ),
//                          InfoRow(
//                           label: 'Current Weight:',
//                           value: latestWeight?.toString() ?? 
//                                  prediction.weight.toString(),
//                           unit: 'kg',
//                           editable: true,
//                           onEdit: () =>
//                               _navigateToWeightEdit(context, prediction, widget.patientId, false),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 24),
//                     _buildHeader('Demographic'),
//                     _buildInfoCard([
//                       // InfoRow(
//                       //   label: 'Date of birth:',
//                       //   value: _getFormattedBirthDate(prediction.yearOfBirth),
//                       //   editable: true,
//                       //   onEdit: () => _navigateToYearOfBirthEdit(
//                       //     context,
//                       //     prediction,
//                       //   ),
//                       // ),
//                       InfoRow(
//                         label: 'Gender (from birth):',
//                         value: prediction.sex.capitalize(),
//                         editable: true,
//                         onEdit: () => _navigateToSexEdit(
//                           context,
//                           prediction,
//                         ),
//                       ),
//                       InfoRow(label: 'Ethnic group:', value: 'Asian'),
//                     ]),
//                     const SizedBox(height: 24),
//                     _buildHeader('Medication'),
//                     _buildInfoCard(
//                       [
//                         InfoRow(
//                           label: 'Medicine:',
//                           value: prediction.medicine ?? 'Rybelsus',
//                         ),
//                         InfoRow(
//                           label: 'Current Dose:',
//                           value: prediction.currentDose.toStringAsFixed(0),
//                           unit: 'mg',
//                           editable: true,
//                           onEdit: () => _navigateToCurrentDoseEdit(
//                             context,
//                             prediction,
//                           ),
//                         ),
//                         InfoRow(
//                           label: 'Current dose duration:',
//                           value: CustomDateUtils.formatWeeksDuration(
//                               prediction.currentDoseStartDate),
//                           unit: 'weeks',
//                           // editable: true,
//                           // onEdit: () => _navigateToCurrentDoseEdit(
//                           //   context,
//                           //   prediction,
//                           // ),
//                         ),
//                         InfoRow(
//                           label: 'Other medicine:',
//                           value: prediction.noOfSupplementaryMedications > 0
//                               ? ' ${prediction.noOfSupplementaryMedications}'
//                               : '-',
//                           editable: true,
//                           onEdit: () => _navigateToSupplementaryMedicationsEdit(
//                             context,
//                             prediction,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               );
//             }
//             return const SizedBox();
//           },
//         ),
//       ),
//     );
//   }

//   Widget _buildHeader(String title) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: Text(
//         title,
//         style: const TextStyle(
//           fontSize: 18,
//           fontWeight: FontWeight.bold,
//           color: Colors.indigo,
//         ),
//         textAlign: TextAlign.center,
//       ),
//     );
//   }

//   Widget _buildInfoCard(List<InfoRow> rows) {
//     return Card(
//       elevation: 2,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       child: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: rows.map((row) => _buildInfoRow(row)).toList(),
//         ),
//       ),
//     );
//   }

//   // Widget _buildInfoRow(InfoRow info) {
//   //   return Padding(
//   //     padding: const EdgeInsets.symmetric(vertical: 8.0),
//   //     child: Row(
//   //       children: [
//   //         SizedBox(
//   //           width: 150,
//   //           child: Text(
//   //             info.label,
//   //             style: const TextStyle(
//   //               fontSize: 16,
//   //               color: Colors.black87,
//   //             ),
//   //           ),
//   //         ),
//   //         Expanded(
//   //           child: Row(
//   //             children: [
//   //               Text(
//   //                 info.value,
//   //                 style: const TextStyle(
//   //                   fontSize: 18,
//   //                   fontWeight: FontWeight.bold,
//   //                   color: Colors.indigo,
//   //                 ),
//   //               ),
//   //               if (info.unit != null) const SizedBox(width: 4),
//   //               if (info.unit != null)
//   //                 Text(
//   //                   info.unit!,
//   //                   style: const TextStyle(
//   //                     fontSize: 14,
//   //                     color: Colors.indigo,
//   //                   ),
//   //                 ),
//   //             ],
//   //           ),
//   //         ),
//   //         if (info.editable)
//   //           IconButton(
//   //               icon: const Icon(Icons.edit, color: Colors.indigo),
//   //               onPressed: info.onEdit ?? () {}),
//   //       ],
//   //     ),
//   //   );
//   // }
//   Widget _buildInfoRow(InfoRow info) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: Row(
//         children: [
//           SizedBox(
//             width: 150,
//             child: Text(
//               info.label,
//               style: const TextStyle(
//                 fontSize: 14,
//                 color: Colors.black87,
//               ),
//             ),
//           ),
//           Expanded(
//             child: Row(
//               children: [
//                 Flexible(
//                   child: Text(
//                     info.value,
//                     style: const TextStyle(
//                       fontSize: 14,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.indigo,
//                     ),
//                     maxLines: 2,
//                   ),
//                 ),
//                 if (info.unit != null) const SizedBox(width: 4),
//                 if (info.unit != null)
//                   Text(
//                     info.unit!,
//                     style: const TextStyle(
//                       fontSize: 12,
//                       color: Colors.indigo,
//                     ),
//                   ),
//               ],
//             ),
//           ),
//           // Always maintain consistent spacing with an empty SizedBox or IconButton
//           SizedBox(
//             width: 40, // Standard IconButton width
//             child: info.editable
//                 ? IconButton(
//                     icon: const Icon(Icons.edit, color: Colors.indigo),
//                     onPressed: info.onEdit ?? () {},
//                   )
//                 : Container(), // Empty container that will take up space
//           ),
//         ],
//       ),
//     );
//   }

//   String _getFormattedBirthDate(int yearOfBirth) {
//     // This is a placeholder. In a real app, you'd calculate based on actual month and day if available
//     // For now, just use a fixed date format
//     // return '21 May $yearOfBirth';
//     return "$yearOfBirth";
//   }
// }

// class InfoRow {
//   final String label;
//   final String value;
//   final String? unit;
//   final bool editable;
//   final VoidCallback? onEdit;

//   InfoRow({
//     required this.label,
//     required this.value,
//     this.unit,
//     this.editable = false,
//     this.onEdit,
//   });
// }

// // Helper extension for string capitalization
// extension StringExtension on String {
//   String capitalize() {
//     return "${this[0].toUpperCase()}${substring(1).toLowerCase()}";
//   }
// }




// Future<void> _navigateToRybelsusStartingDoseEdit(
//   BuildContext context,
//   PredictionModel prediction,
//   bool flag,
// ) async {
//   // Create a temporary map to store answers
//   Map<String, dynamic> answers = {
//     'startingDose': prediction.rybelsusTreatmentStartingDose?.toInt(),
//     'startMonth': prediction.rybelsusTreatmentStartMonth?.toString(),
//     'startYear': prediction.rybelsusTreatmentStartYear?.toString(),
//     'startDate': prediction.rybelsusTreatmentStartDate?.toIso8601String()
//   };

//   // If both startMonth and startYear are available, construct the date
//   // if (prediction.rybelsusTreatmentStartMonth != null &&
//   //     prediction.rybelsusTreatmentStartYear != null) {
//   //   final dateTime = DateTime(
//   //     prediction.rybelsusTreatmentStartYear!,
//   //     prediction.rybelsusTreatmentStartMonth!,
//   //     1, // Default to first day of month
//   //   );
//   //   answers['startDate'] = dateTime.toIso8601String();
//   // }

//   // Create necessary form key
//   final GlobalKey<FormState> startDateFormKey = GlobalKey<FormState>();

//   // Determine dark mode status
//   final isDarkMode =
//       context.read<ThemeBloc>().state.themeData == AppThemes.darkTheme;

//   // Track if changes were made and if the form is valid for enabling the button
//   bool isFormValid =
//       true; // Set initially to true since we start with valid data

//   final rybelsusStartResult = await Navigator.push(
//     context,
//     MaterialPageRoute(
//       builder: (context) => BlocProvider.value(
//         value: BlocProvider.of<PredictionBloc>(context),
//         child: StatefulBuilder(
//           builder: (context, setState) => Scaffold(
//             appBar: AppBar(
//               backgroundColor: const Color(0xFF0F2B7A),
//               elevation: 0,
//               iconTheme: const IconThemeData(color: Colors.white),
//               leading: IconButton(
//                 icon: const Icon(Icons.arrow_back, color: Colors.white),
//                 onPressed: () => Navigator.pop(context, false),
//               ),
//               title: const Text(
//                 'Update Rybelsus Start Info',
//                 style: TextStyle(color: Colors.white),
//               ),
//               centerTitle: true,
//             ),
//             body: StartingDateAndDoseScreen(
//               isDarkMode: isDarkMode,
//               answers: answers,
//               onAnswersChanged: (newAnswers) {
//                 setState(() {
//                   answers = newAnswers;
//                   // Check if both starting dose and date are valid
//                   isFormValid = newAnswers['startingDose'] != null &&
//                       newAnswers['startDate'] != null;
//                 });
//               },
//               isEdit: true,
//               showStartingDate: flag || false,
//               showStartingDoes: !flag,
//               onNext: () {
//                 if (isFormValid) {
//                   Navigator.pop(context, true); // Pop with success result
//                 }
//               },
//               formKey: startDateFormKey,
//               // Pass the current dose start date as maximum allowed date
//               maxAllowedDate: prediction.currentDoseStartDate,
//             ),
//           ),
//         ),
//       ),
//     ),
//   );

//   // If changes were confirmed, update the prediction
//   if (rybelsusStartResult == true) {
//     // Parse the date components
//     int? newStartMonth;
//     int? newStartYear;

//     if (answers['startMonth'] != null) {
//       newStartMonth = int.tryParse(answers['startMonth']);
//     }

//     if (answers['startYear'] != null) {
//       newStartYear = int.tryParse(answers['startYear']);
//     }

//     // Get the new starting dose
//     final newStartingDose = answers['startingDose'];

//     final newStartDate = answers['startDate'];

//     // Additional validation before updating
//     if (newStartDate != null && prediction.currentDoseStartDate != null) {
//       final selectedDate = DateTime.parse(newStartDate);
//       if (selectedDate.isAfter(prediction.currentDoseStartDate!)) {
//         // Show error message
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text(
//               'Rybelsus start date cannot be after current dose start date (${CustomDateUtils.formatDate(prediction.currentDoseStartDate.toString())})',
//               style: const TextStyle(
//                 fontWeight: FontWeight.w500,
//                 fontSize: 16,
//                 fontFamily: 'Apis',
//                 color: Colors.white
//               ),
//             ),
//             backgroundColor: Colors.amber,
//             duration: const Duration(seconds: 2),
//           ),
//         );
//         return; // Don't proceed with update
//       }
//     }

//     // Create updated prediction with new values
//     final updatedPrediction = PredictionModel(
//       id: prediction.id,
//       patientId: prediction.patientId,
//       bloodSugarLevel: prediction.bloodSugarLevel,
//       diagnosedMonth: prediction.diagnosedMonth ?? 0,
//       diagnosedYear: prediction.diagnosedYear,
//       medicine: prediction.medicine,
//       currentDose: prediction.currentDose,
//       currentDoseStartDate: prediction.currentDoseStartDate,
//       noOfSupplementaryMedications: prediction.noOfSupplementaryMedications,
//       weight: prediction.weight,
//       sex: prediction.sex,
//       rybelsusTreatmentStartMonth: newStartMonth,
//       rybelsusTreatmentStartYear: newStartYear,
//       rybelsusTreatmentStartingDose: newStartingDose,
//       yearOfBirth: prediction.yearOfBirth,
//       rybelsusTreatmentStartDate: DateTime.parse(newStartDate),
//     );

//     // Update the prediction if we have valid data
//     if (newStartingDose != null || newStartDate != null) {
//       context.read<PredictionBloc>().add(
//             UpdatePredictionEvent(
//               id: prediction.id ?? 0,
//               request: updatedPrediction,
//             ),
//           );
//     }
//   }
// }

// Future<void> _navigateToDoseDurationEdit(
//   BuildContext context,
//   PredictionModel prediction,
// ) async {
//   // Create a temporary map to store answers
//   Map<String, dynamic> answers = {
//     // 'doseDuration': prediction.currentDoseDuration,
//     'currentDose': prediction.currentDose,
//     // Add start date information needed for validation
//     'startYear': prediction.rybelsusTreatmentStartYear,
//     'startMonth': prediction.rybelsusTreatmentStartMonth,
//   };

//   // Create necessary form key and focus node
//   final GlobalKey<FormState> doseDurationFormKey = GlobalKey<FormState>();
//   final FocusNode doseDurationFocusNode = FocusNode();

//   // Determine dark mode status
//   final isDarkMode =
//       context.read<ThemeBloc>().state.themeData == AppThemes.darkTheme;

//   // Track if changes were made and if the form is valid for enabling the button
//   bool isFormValid =
//       true; // Set initially to true since we start with valid data

//   final doseDurationResult = await Navigator.push(
//     context,
//     MaterialPageRoute(
//       builder: (context) => BlocProvider.value(
//         value: BlocProvider.of<PredictionBloc>(context),
//         child: StatefulBuilder(
//           builder: (context, setState) => Scaffold(
//             appBar: AppBar(
//               backgroundColor: const Color(0xFF0F2B7A),
//               elevation: 0,
//               iconTheme: const IconThemeData(color: Colors.white),
//               leading: IconButton(
//                 icon: const Icon(Icons.arrow_back, color: Colors.white),
//                 onPressed: () => Navigator.pop(context, false),
//               ),
//               title: const Text(
//                 'Update Dose Duration',
//                 style: TextStyle(color: Colors.white),
//               ),
//               centerTitle: true,
//             ),
//             body: DoseDurationScreen(
//               isDarkMode: isDarkMode,
//               answers: answers,
//               onAnswerChanged: (newAnswers) {
//                 setState(() {
//                   answers.addAll(newAnswers);
//                   isFormValid = answers['doseDuration'] != null;
//                 });
//               },
//               onNext: () {
//                 // Validate the form before proceeding
//                 if (doseDurationFormKey.currentState!.validate()) {
//                   Navigator.pop(context, true); // Pop with success result
//                 }
//               },
//               formKey: doseDurationFormKey,
//               doseDurationFocusNode: doseDurationFocusNode,
//             ),
//           ),
//         ),
//       ),
//     ),
//   );

//   // If changes were confirmed, update the prediction
//   if (doseDurationResult == true) {
//     // Update the prediction with the new dose duration
//     final newDoseDuration = answers['doseDuration'];

//     final updatedPrediction = PredictionModel(
//         id: prediction.id,
//         patientId: prediction.patientId,
//         bloodSugarLevel: prediction.bloodSugarLevel,
//         diagnosedMonth: prediction.diagnosedMonth ?? 0,
//         diagnosedYear: prediction.diagnosedYear,
//         medicine: prediction.medicine,
//         currentDose: prediction.currentDose,
//         // currentDoseDuration: newDoseDuration,
//         currentDoseStartDate: prediction.currentDoseStartDate,
//         noOfSupplementaryMedications: prediction.noOfSupplementaryMedications,
//         weight: prediction.weight,
//         sex: prediction.sex,
//         rybelsusTreatmentStartMonth: prediction.rybelsusTreatmentStartMonth,
//         rybelsusTreatmentStartYear: prediction.rybelsusTreatmentStartYear,
//         rybelsusTreatmentStartingDose: prediction.rybelsusTreatmentStartingDose,
//         yearOfBirth: prediction.yearOfBirth,
//         rybelsusTreatmentStartDate: prediction.rybelsusTreatmentStartDate);

//     if (newDoseDuration != null) {
//       context.read<PredictionBloc>().add(
//             UpdatePredictionEvent(
//               id: prediction.id ?? 0,
//               request: updatedPrediction,
//             ),
//           );
//     }
//   }
// }

// Future<void> _navigateToYearOfBirthEdit(
//   BuildContext context,
//   PredictionModel prediction,
// ) async {
//   // Create a temporary map to store answers (only need yearOfBirth initially)
//   Map<String, dynamic> answers = {
//     'yearOfBirth': prediction.yearOfBirth,
//   };

//   // Create necessary form key and focus node
//   final GlobalKey<FormState> yearOfBirthFormKey = GlobalKey<FormState>();
//   final FocusNode yearOfBirthFocusNode = FocusNode();

//   // Determine dark mode status
//   final isDarkMode =
//       context.read<ThemeBloc>().state.themeData == AppThemes.darkTheme;

//   // Track if form is valid for enabling the button (initially true since we start with valid data)
//   bool isFormValid = true;

//   final yearOfBirthResult = await Navigator.push(
//     context,
//     MaterialPageRoute(
//       builder: (context) => BlocProvider.value(
//         value: BlocProvider.of<PredictionBloc>(context),
//         child: StatefulBuilder(
//           builder: (context, setState) => Scaffold(
//             appBar: AppBar(
//               backgroundColor: const Color(0xFF0F2B7A),
//               elevation: 0,
//               iconTheme: const IconThemeData(color: Colors.white),
//               leading: IconButton(
//                 icon: const Icon(Icons.arrow_back, color: Colors.white),
//                 onPressed: () => Navigator.pop(context, false),
//               ),
//               title: const Text(
//                 'Update Year of Birth',
//                 style: TextStyle(color: Colors.white),
//               ),
//               centerTitle: true,
//             ),
//             body: YearOfBirthScreen(
//               isDarkMode: isDarkMode,
//               answers: answers,
//               onAnswersChanged: (newAnswers) {
//                 setState(() {
//                   answers = newAnswers;
//                   isFormValid = newAnswers['yearOfBirth'] != null;
//                 });
//               },
//               onNext: () {
//                 // Validate the form before proceeding
//                 if (yearOfBirthFormKey.currentState!.validate()) {
//                   Navigator.pop(context, true); // Pop with success result
//                 }
//               },
//               formKey: yearOfBirthFormKey,
//               yearOfBirthFocusNode: yearOfBirthFocusNode,
//             ),
//           ),
//         ),
//       ),
//     ),
//   );

//   // If changes were confirmed, update the prediction
//   if (yearOfBirthResult == true) {
//     // Update the prediction with the new year of birth
//     final newYearOfBirth = answers['yearOfBirth'];

//     final updatedPrediction = PredictionModel(
//         id: prediction.id,
//         patientId: prediction.patientId,
//         bloodSugarLevel: prediction.bloodSugarLevel,
//         diagnosedMonth: prediction.diagnosedMonth ?? 0,
//         diagnosedYear: prediction.diagnosedYear,
//         medicine: prediction.medicine,
//         currentDose: prediction.currentDose,
//         currentDoseStartDate: prediction.currentDoseStartDate,

//         // currentDoseDuration: prediction.currentDoseDuration,
//         noOfSupplementaryMedications: prediction.noOfSupplementaryMedications,
//         weight: prediction.weight,
//         sex: prediction.sex,
//         rybelsusTreatmentStartMonth: prediction.rybelsusTreatmentStartMonth,
//         rybelsusTreatmentStartYear: prediction.rybelsusTreatmentStartYear,
//         rybelsusTreatmentStartingDose: prediction.rybelsusTreatmentStartingDose,
//         yearOfBirth: newYearOfBirth,
//         rybelsusTreatmentStartDate: prediction.rybelsusTreatmentStartDate);

//     if (newYearOfBirth != null) {
//       context.read<PredictionBloc>().add(
//             UpdatePredictionEvent(
//               id: prediction.id ?? 0,
//               request: updatedPrediction,
//             ),
//           );
//     }
//   }
// }

// Future<void> _navigateToDiagnosisDateEdit(
//   BuildContext context,
//   PredictionModel prediction,
// ) async {
//   // Create a temporary map to store answers
//   Map<String, dynamic> answers = {
//     'diagnosisYear': prediction.diagnosedYear.toString(),
//   };

//   // Add diagnosis month if available
//   if (prediction.diagnosedMonth != null) {
//     answers['diagnosisMonth'] = prediction.diagnosedMonth.toString();
//   }

//   // Create necessary form key
//   final GlobalKey<FormState> diagnosisDateFormKey = GlobalKey<FormState>();

//   // Determine dark mode status
//   final isDarkMode =
//       context.read<ThemeBloc>().state.themeData == AppThemes.darkTheme;

//   final diagnosisDateResult = await Navigator.push(
//     context,
//     MaterialPageRoute(
//       builder: (context) => BlocProvider.value(
//         value: BlocProvider.of<PredictionBloc>(context),
//         child: StatefulBuilder(
//           builder: (context, setState) => Scaffold(
//             appBar: AppBar(
//               backgroundColor: const Color(0xFF0F2B7A),
//               elevation: 0,
//               iconTheme: const IconThemeData(color: Colors.white),
//               leading: IconButton(
//                 icon: const Icon(Icons.arrow_back, color: Colors.white),
//                 onPressed: () => Navigator.pop(context, false),
//               ),
//               title: const Text(
//                 'Update Diagnosis Date',
//                 style: TextStyle(color: Colors.white),
//               ),
//               centerTitle: true,
//             ),
//             body: DiagnosisDateScreen(
//               isDarkMode: isDarkMode,
//               answers: answers,
//               onAnswersChanged: (newAnswers) {
//                 setState(() {
//                   answers = newAnswers;
//                 });
//               },
//               isEdit: true,
//               onNext: () {
//                 if (diagnosisDateFormKey.currentState!.validate()) {
//                   Navigator.pop(context, true); // Pop with success result
//                 }
//               },
//               formKey: diagnosisDateFormKey,
//             ),
//           ),
//         ),
//       ),
//     ),
//   );

//   // If changes were confirmed, update the prediction
//   if (diagnosisDateResult == true) {
//     // Get the new diagnosis month and year values
//     final newDiagnosisYear = int.tryParse(answers['diagnosisYear'] ?? '');
//     final newDiagnosisMonth = int.tryParse(answers['diagnosisMonth'] ?? '');

//     // Create updated prediction model with new values
//     final updatedPrediction = PredictionModel(
//         id: prediction.id,
//         patientId: prediction.patientId,
//         bloodSugarLevel: prediction.bloodSugarLevel,
//         diagnosedMonth: newDiagnosisMonth,
//         diagnosedYear: newDiagnosisYear ?? prediction.diagnosedYear,
//         medicine: prediction.medicine,
//         currentDose: prediction.currentDose,
//         currentDoseStartDate: prediction.currentDoseStartDate,

//         // currentDoseDuration: prediction.currentDoseDuration,
//         noOfSupplementaryMedications: prediction.noOfSupplementaryMedications,
//         weight: prediction.weight,
//         sex: prediction.sex,
//         rybelsusTreatmentStartMonth: prediction.rybelsusTreatmentStartMonth,
//         rybelsusTreatmentStartYear: prediction.rybelsusTreatmentStartYear,
//         rybelsusTreatmentStartingDose: prediction.rybelsusTreatmentStartingDose,
//         yearOfBirth: prediction.yearOfBirth,
//         rybelsusTreatmentStartDate: prediction.rybelsusTreatmentStartDate);

//     // Dispatch the update event
//     if (newDiagnosisYear != null) {
//       context.read<PredictionBloc>().add(
//             UpdatePredictionEvent(
//               id: prediction.id ?? 0,
//               request: updatedPrediction,
//             ),
//           );
//     }
//   }
// }

// Future<void> _navigateToSupplementaryMedicationsEdit(
//   BuildContext context,
//   PredictionModel prediction,
// ) async {
//   // Create a temporary map to store answers
//   Map<String, dynamic> answers = {
//     'conMeds': prediction.noOfSupplementaryMedications,
//   };

//   // Determine dark mode status
//   final isDarkMode =
//       context.read<ThemeBloc>().state.themeData == AppThemes.darkTheme;

//   // Track if changes were made and if the form is valid for enabling the button
//   bool isFormValid =
//       true; // Set initially to true since we start with valid data

//   final medicationsResult = await Navigator.push(
//     context,
//     MaterialPageRoute(
//       builder: (context) => BlocProvider.value(
//         value: BlocProvider.of<PredictionBloc>(context),
//         child: StatefulBuilder(
//           builder: (context, setState) => Scaffold(
//             appBar: AppBar(
//               backgroundColor: const Color(0xFF0F2B7A),
//               elevation: 0,
//               iconTheme: const IconThemeData(color: Colors.white),
//               leading: IconButton(
//                 icon: const Icon(Icons.arrow_back, color: Colors.white),
//                 onPressed: () => Navigator.pop(context, false),
//               ),
//               title: const Text(
//                 'Update Supplementary Medications',
//                 style: TextStyle(color: Colors.white),
//               ),
//               centerTitle: true,
//             ),
//             body: SupplementaryMedicationsScreen(
//               isDarkMode: isDarkMode,
//               answers: answers,
//               onAnswerChanged: (newAnswers) {
//                 setState(() {
//                   answers = newAnswers;
//                   isFormValid = newAnswers['conMeds'] != null;
//                 });
//               },
//               isEdit: true,
//               onNext: () {
//                 // Validate before proceeding
//                 if (isFormValid) {
//                   Navigator.pop(context, true); // Pop with success result
//                 }
//               },
//             ),
//           ),
//         ),
//       ),
//     ),
//   );

//   // If changes were confirmed, update the prediction
//   if (medicationsResult == true) {
//     // Update the prediction with the new supplementary medications count
//     final newMedicationsCount = answers['conMeds'];

//     final updatedPrediction = PredictionModel(
//         id: prediction.id,
//         patientId: prediction.patientId,
//         bloodSugarLevel: prediction.bloodSugarLevel,
//         diagnosedMonth: prediction.diagnosedMonth ?? 0,
//         diagnosedYear: prediction.diagnosedYear,
//         medicine: prediction.medicine,
//         currentDose: prediction.currentDose,
//         currentDoseStartDate: prediction.currentDoseStartDate,

//         // currentDoseDuration: prediction.currentDoseDuration,
//         noOfSupplementaryMedications: newMedicationsCount,
//         weight: prediction.weight,
//         sex: prediction.sex,
//         rybelsusTreatmentStartMonth: prediction.rybelsusTreatmentStartMonth,
//         rybelsusTreatmentStartYear: prediction.rybelsusTreatmentStartYear,
//         rybelsusTreatmentStartingDose: prediction.rybelsusTreatmentStartingDose,
//         yearOfBirth: prediction.yearOfBirth,
//         rybelsusTreatmentStartDate: prediction.rybelsusTreatmentStartDate);

//     if (newMedicationsCount != null) {
//       context.read<PredictionBloc>().add(
//             UpdatePredictionEvent(
//               id: prediction.id ?? 0,
//               request: updatedPrediction,
//             ),
//           );
//     }
//   }
// }

// Future<void> _navigateToSexEdit(
//   BuildContext context,
//   PredictionModel prediction,
// ) async {
//   // Create a temporary map to store answers (only need sex initially)
//   Map<String, dynamic> answers = {
//     'sex': prediction.sex,
//   };

//   // Determine dark mode status
//   final isDarkMode =
//       context.read<ThemeBloc>().state.themeData == AppThemes.darkTheme;

//   // Track if changes were made and if the form is valid
//   bool isFormValid =
//       true; // Set initially to true since we start with valid data

//   final sexResult = await Navigator.push(
//     context,
//     MaterialPageRoute(
//       builder: (context) => BlocProvider.value(
//         value: BlocProvider.of<PredictionBloc>(context),
//         child: StatefulBuilder(
//           builder: (context, setState) => Scaffold(
//             appBar: AppBar(
//               backgroundColor: const Color(0xFF0F2B7A),
//               elevation: 0,
//               iconTheme: const IconThemeData(color: Colors.white),
//               leading: IconButton(
//                 icon: const Icon(Icons.arrow_back, color: Colors.white),
//                 onPressed: () => Navigator.pop(context, false),
//               ),
//               title: const Text(
//                 'Update Sex',
//                 style: TextStyle(color: Colors.white),
//               ),
//               centerTitle: true,
//             ),
//             body: SexScreen(
//               isDarkMode: isDarkMode,
//               answers: answers,
//               onAnswersChanged: (newAnswers) {
//                 setState(() {
//                   answers = newAnswers;
//                   isFormValid = newAnswers['sex'] != null;
//                 });
//               },
//               isEdit: true,
//               onNext: () {
//                 Navigator.pop(context, true); // Pop with success result
//               },
//             ),
//           ),
//         ),
//       ),
//     ),
//   );

//   // If changes were confirmed, update the prediction
//   if (sexResult == true) {
//     // Update the prediction with the new sex value
//     final newSexValue = answers['sex'];

//     final updatedPrediction = PredictionModel(
//         id: prediction.id,
//         patientId: prediction.patientId,
//         bloodSugarLevel: prediction.bloodSugarLevel,
//         diagnosedMonth: prediction.diagnosedMonth ?? 0,
//         diagnosedYear: prediction.diagnosedYear,
//         medicine: prediction.medicine,
//         currentDose: prediction.currentDose,
//         currentDoseStartDate: prediction.currentDoseStartDate,

//         // currentDoseDuration: prediction.currentDoseDuration,
//         noOfSupplementaryMedications: prediction.noOfSupplementaryMedications,
//         weight: prediction.weight,
//         sex: newSexValue,
//         rybelsusTreatmentStartMonth: prediction.rybelsusTreatmentStartMonth,
//         rybelsusTreatmentStartYear: prediction.rybelsusTreatmentStartYear,
//         rybelsusTreatmentStartingDose: prediction.rybelsusTreatmentStartingDose,
//         yearOfBirth: prediction.yearOfBirth,
//         rybelsusTreatmentStartDate: prediction.rybelsusTreatmentStartDate);

//     if (newSexValue != null) {
//       context.read<PredictionBloc>().add(
//             UpdatePredictionEvent(
//               id: prediction.id ?? 0,
//               request: updatedPrediction,
//             ),
//           );
//     }
//   }
// }

// Future<void> _navigateToCurrentDoseEdit(
//   BuildContext context,
//   PredictionModel prediction,
// ) async {
//   // Create a temporary map to store answers (only need currentDose initially)
//   Map<String, dynamic> answers = {
//     'currentDose': prediction.currentDose,
//     // 'doseDuration': prediction.currentDoseDuration,
//     // Add start date information needed for validation
//     'currentDoseStartDate': prediction.currentDoseStartDate,

//     'startYear': prediction.rybelsusTreatmentStartYear,
//     'startMonth': prediction.rybelsusTreatmentStartMonth,
//     'startDate' : prediction.rybelsusTreatmentStartDate,
//   };

//   if (prediction.currentDoseStartDate != null) {
//     final weeks =
//         CustomDateUtils.calculateWeeksBetween(prediction.currentDoseStartDate);
//     answers['doseDuration'] = weeks;
//   }

//   final GlobalKey<FormState> doseDurationFormKey = GlobalKey<FormState>();
//   final FocusNode doseDurationFocusNode = FocusNode();

//   // Create necessary form key for validation
//   final GlobalKey<FormState> currentDoseFormKey = GlobalKey<FormState>();

//   // Determine dark mode status
//   final isDarkMode =
//       context.read<ThemeBloc>().state.themeData == AppThemes.darkTheme;

//   // Track if the form is valid for enabling the button
//   bool isFormValid =
//       true; // Set initially to true since we start with valid data

//   final doseResult = await Navigator.push(
//     context,
//     MaterialPageRoute(
//       builder: (context) => BlocProvider.value(
//         value: BlocProvider.of<PredictionBloc>(context),
//         child: StatefulBuilder(
//           builder: (context, setState) => Scaffold(
//             appBar: AppBar(
//               backgroundColor: const Color(0xFF0F2B7A),
//               elevation: 0,
//               iconTheme: const IconThemeData(color: Colors.white),
//               leading: IconButton(
//                 icon: const Icon(Icons.arrow_back, color: Colors.white),
//                 onPressed: () => Navigator.pop(context, false),
//               ),
//               title: const Text(
//                 'Update Current Dose',
//                 style: TextStyle(color: Colors.white),
//               ),
//               centerTitle: true,
//             ),
//             body: CurrentDoseScreen(
//               isDarkMode: isDarkMode,
//               answers: answers,
//               onAnswerChanged: (newAnswers) {
//                 setState(() {
//                   answers.addAll(newAnswers);

//                   isFormValid = newAnswers['currentDose'] != null ||
//                       newAnswers['doseDuration'];
//                 });
//               },
//               onNext: () {
//                 // Validate if needed before proceeding

//                 if (isFormValid &&
//                     doseDurationFormKey.currentState!.validate()) {
//                   Navigator.pop(context, true); // Pop with success result
//                 }
//               },
//               isEditMode: true,
//               showCurrentDoseWeek: false,
//               formKey: doseDurationFormKey,
//               doseDurationFocusNode: doseDurationFocusNode,
//             ),
//           ),
//         ),
//       ),
//     ),
//   );

//   // If changes were confirmed, update the prediction
//   if (doseResult == true) {
//     // Update the prediction with the new current dose

//     final newDoseValue = answers['currentDose'];

//     final newDoseDuration = answers['doseDuration'];

//     final newDoseStartDate =
//         CustomDateUtils.calculateStartDate(answers['doseDuration']);

//     final updatedPrediction = PredictionModel(
//         id: prediction.id,
//         patientId: prediction.patientId,
//         bloodSugarLevel: prediction.bloodSugarLevel,
//         diagnosedMonth: prediction.diagnosedMonth ?? 0,
//         diagnosedYear: prediction.diagnosedYear,
//         medicine: prediction.medicine,
//         currentDose: newDoseValue,

//         // currentDoseDuration: newDoseDuration,
//         currentDoseStartDate: newDoseStartDate,
//         noOfSupplementaryMedications: prediction.noOfSupplementaryMedications,
//         weight: prediction.weight,
//         sex: prediction.sex,
//         rybelsusTreatmentStartMonth: prediction.rybelsusTreatmentStartMonth,
//         rybelsusTreatmentStartYear: prediction.rybelsusTreatmentStartYear,
//         rybelsusTreatmentStartingDose: prediction.rybelsusTreatmentStartingDose,
//         yearOfBirth: prediction.yearOfBirth,
//         rybelsusTreatmentStartDate: prediction.rybelsusTreatmentStartDate);

//     if (newDoseValue != null ||
//         newDoseDuration != null ||
//         newDoseStartDate != prediction.currentDoseStartDate) {
//       context.read<PredictionBloc>().add(
//             UpdatePredictionEvent(
//               id: prediction.id ?? 0,
//               request: updatedPrediction,
//             ),
//           );
//     }
//   }
// }

