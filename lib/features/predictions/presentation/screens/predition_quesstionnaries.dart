// // import 'package:flutter/material.dart';
// // import 'package:flutter/services.dart';
// // import 'package:flutter_bloc/flutter_bloc.dart';
// // import 'package:intl/intl.dart';
// // import 'package:novo_app/core/constants/prefs.dart';
// // import 'package:novo_app/core/themes/theme_bloc.dart';
// // import 'package:novo_app/core/themes/themes.dart';
// // import 'package:novo_app/features/auth/domain/entities/user_save_details.dart';
// // import 'package:novo_app/features/predictions/data/model/prediction_post_request_model.dart';
// // import 'package:novo_app/features/predictions/presentation/bloc/predictions_bloc/prediction_bloc.dart';
// // import 'package:novo_app/features/predictions/presentation/screens/blood_sugar_screen.dart';
// // import 'package:novo_app/features/predictions/presentation/screens/complete_screen.dart';
// // import 'package:novo_app/features/predictions/presentation/screens/confirmation_screen.dart';
// // import 'package:novo_app/features/predictions/presentation/screens/current_dose.dart';
// // import 'package:novo_app/features/predictions/presentation/screens/diagnosis_date_screen.dart';
// // import 'package:novo_app/features/predictions/presentation/screens/dose_duration_screen.dart';
// // import 'package:novo_app/features/predictions/presentation/screens/sex_screen.dart';
// // import 'package:novo_app/features/predictions/presentation/screens/startingdate_and_dose_screen.dart';
// // import 'package:novo_app/features/predictions/presentation/screens/supplementry_screen.dart';
// // import 'package:novo_app/features/predictions/presentation/screens/weight_screen.dart';
// // import 'package:novo_app/features/predictions/presentation/screens/year_of_birth.dart';
// // import 'package:novo_app/features/predictions/presentation/widgets/count_button.dart';
// // import 'package:novo_app/features/predictions/presentation/widgets/dose_button.dart';
// // import 'package:novo_app/features/predictions/presentation/widgets/gender_button.dart';
// // import 'package:novo_app/features/predictions/presentation/widgets/question_card_widget.dart';
// // import 'package:novo_app/features/predictions/utils/date_picker.dart';
// // import 'package:novo_app/features/predictions/utils/date_utilis.dart';
// // import 'package:novo_app/features/predictions/utils/focus_manager.dart';
// // import 'package:novo_app/features/predictions/utils/form_validation_manager.dart';
// // import 'package:novo_app/features/predictions/utils/form_validator.dart';
// // import 'package:novo_app/features/ryblesus_your_progress/presentation/screen/weight/presentation/weight_screen.dart';
// // import 'prediction_screen.dart';
// //
// // class QuestionnaireScreen extends StatefulWidget {
// //   const QuestionnaireScreen({super.key});
// //
// //   @override
// //   State<QuestionnaireScreen> createState() => _QuestionnaireScreenState();
// // }
// //
// // class _QuestionnaireScreenState extends State<QuestionnaireScreen> {
// //   int _currentPageIndex = 0;
// //   final int _totalPages = 10;
// //   final PageController _pageController = PageController();
// //
// //   final GlobalKey<FormState> _bloodSugarFormKey = GlobalKey<FormState>();
// //   final GlobalKey<FormState> _diagnosisDateFormKey = GlobalKey<FormState>();
// //   final GlobalKey<FormState> _startDateFormKey = GlobalKey<FormState>();
// //   final GlobalKey<FormState> _currentDoseFormKey = GlobalKey<FormState>();
// //   final GlobalKey<FormState> _weightFormKey = GlobalKey<FormState>();
// //   final GlobalKey<FormState> _yearOfBirthFormKey = GlobalKey<FormState>();
// //
// //   final FocusNode _a1cFocusNode = FocusNode();
// //   final FocusNode _doseDurationFocusNode = FocusNode();
// //   final FocusNode _startWeightFocusNode = FocusNode();
// //   final FocusNode _yearOfBirthFocusNode = FocusNode();
// //
// //   // Store answers
// //   final Map<String, dynamic> _answers = {};
// //   bool _dontShowAgain = false;
// //
// //   @override
// //   void dispose() {
// //     _pageController.dispose();
// //     _a1cFocusNode.dispose();
// //     _doseDurationFocusNode.dispose();
// //     _startWeightFocusNode.dispose();
// //     _yearOfBirthFocusNode.dispose();
// //     _pageController.dispose();
// //     super.dispose();
// //   }
// //
// //   bool _validateCurrentForm() {
// //     return FormValidationManager.validateCurrentForm(
// //       currentPageIndex: _currentPageIndex,
// //       bloodSugarFormKey: _bloodSugarFormKey,
// //       diagnosisDateFormKey: _diagnosisDateFormKey,
// //       startDateFormKey: _startDateFormKey,
// //       doseDurationFormKey: _currentDoseFormKey,
// //       weightFormKey: _weightFormKey,
// //       yearOfBirthFormKey: _yearOfBirthFormKey,
// //     );
// //   }
// //
// //   void _goToNextScreen() {
// //     // Validate the current form before proceeding
// //     if (_validateCurrentForm()) {
// //       if (_currentPageIndex < _totalPages - 1) {
// //         setState(() {
// //           _currentPageIndex++;
// //         });
// //         _pageController.animateToPage(
// //           _currentPageIndex,
// //           duration: const Duration(milliseconds: 300),
// //           curve: Curves.easeInOut,
// //         );
// //
// //         WidgetsBinding.instance.addPostFrameCallback((_) {
// //           _setFocusForCurrentPage();
// //         });
// //       }
// //     }
// //   }
// //
// //   void _goToPreviousScreen() {
// //     if (_currentPageIndex > 0) {
// //       setState(() {
// //         _currentPageIndex--;
// //       });
// //       _pageController.animateToPage(
// //         _currentPageIndex,
// //         duration: const Duration(milliseconds: 300),
// //         curve: Curves.easeInOut,
// //       );
// //
// //       WidgetsBinding.instance.addPostFrameCallback((_) {
// //         _setFocusForCurrentPage();
// //       });
// //     }
// //   }
// //
// //   void _setFocusForCurrentPage() {
// //     CustomFocusManager.setFocusForPage(
// //       currentPageIndex: _currentPageIndex,
// //       a1cFocusNode: _a1cFocusNode,
// //       doseDurationFocusNode: _doseDurationFocusNode,
// //       startWeightFocusNode: _startWeightFocusNode,
// //       yearOfBirthFocusNode: _yearOfBirthFocusNode,
// //       context: context,
// //     );
// //   }
// //
// //   void _updateAnswers(Map<String, dynamic> newAnswers) {
// //     setState(() {
// //       _answers.addAll(newAnswers);
// //     });
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return BlocBuilder<ThemeBloc, ThemeState>(
// //       builder: (context, themeState) {
// //         final isDarkMode = themeState.themeData == AppThemes.darkTheme;
// //         return Scaffold(
// //           appBar: AppBar(
// //             backgroundColor: const Color(0xFF0F2B7A),
// //             elevation: 0,
// //             iconTheme: const IconThemeData(color: Colors.white),
// //             leading: _currentPageIndex > 0
// //                 ? IconButton(
// //                     icon: const Icon(Icons.arrow_back, color: Colors.white),
// //                     onPressed: _goToPreviousScreen,
// //                   )
// //                 : null,
// //             title: LinearProgressIndicator(
// //               value: (_currentPageIndex + 1) / _totalPages,
// //               backgroundColor: Colors.white.withOpacity(0.3),
// //               valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
// //             ),
// //             toolbarHeight: 80,
// //             centerTitle: true,
// //           ),
// //           body: PageView(
// //             controller: _pageController,
// //             physics: const NeverScrollableScrollPhysics(),
// //             children: [
// //               BloodSugarScreen(
// //                 isDarkMode: isDarkMode,
// //                 answers: _answers,
// //                 onAnswersChanged: _updateAnswers,
// //                 onNext: _goToNextScreen,
// //                 formKey: _bloodSugarFormKey,
// //                 a1cFocusNode: _a1cFocusNode,
// //               ),
// //               DiagnosisDateScreen(
// //                 isDarkMode: isDarkMode,
// //                 answers: _answers,
// //                 onAnswersChanged: _updateAnswers,
// //                 onNext: _goToNextScreen,
// //                 formKey: _diagnosisDateFormKey,
// //               ),
// //               StartingDateAndDoseScreen(
// //                 isDarkMode: isDarkMode,
// //                 answers: _answers,
// //                 onAnswersChanged: _updateAnswers,
// //                 onNext: _goToNextScreen,
// //                 formKey: _startDateFormKey,
// //               ),
// //               CurrentDoseScreen(
// //                 isDarkMode: isDarkMode,
// //                 answers: _answers,
// //                 onAnswerChanged: _updateAnswers,
// //                 onNext: _goToNextScreen,
// //                 formKey: _currentDoseFormKey,
// //                 doseDurationFocusNode: _doseDurationFocusNode,
// //               ),
// //               SupplementaryMedicationsScreen(
// //                 isDarkMode: isDarkMode,
// //                 answers: _answers,
// //                 onAnswerChanged: _updateAnswers,
// //                 onNext: _goToNextScreen,
// //               ),
// //               QuestionWeightScreen(
// //                 isDarkMode: isDarkMode,
// //                 answers: _answers,
// //                 onAnswerChanged: _updateAnswers,
// //                 onNext: _goToNextScreen,
// //                 formKey: _weightFormKey,
// //                 startWeightFocusNode: _startWeightFocusNode,
// //               ),
// //               YearOfBirthScreen(
// //                 isDarkMode: isDarkMode,
// //                 answers: _answers,
// //                 onAnswersChanged: _updateAnswers,
// //                 onNext: _goToNextScreen,
// //                 formKey: _yearOfBirthFormKey,
// //                 yearOfBirthFocusNode: _yearOfBirthFocusNode,
// //               ),
// //               SexScreen(
// //                 isDarkMode: isDarkMode,
// //                 answers: _answers,
// //                 onAnswersChanged: _updateAnswers,
// //                 onNext: _goToNextScreen,
// //               ),
// //               CompletionScreen(
// //                 isDarkMode: isDarkMode,
// //                 onNext: _goToNextScreen,
// //               ),
// //               ConfirmationScreen(
// //                 isDarkMode: isDarkMode,
// //                 answers: _answers,
// //                 dontShowAgain: _dontShowAgain,
// //                 onDontShowAgainChanged: (value) {
// //                   setState(() {
// //                     _dontShowAgain = value;
// //                   });
// //                 },
// //               ),
// //             ],
// //           ),
// //         );
// //       },
// //     );
// //   }
// // }
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:intl/intl.dart';
// import 'package:novo_website/core/themes/theme_bloc.dart';
// import 'package:novo_website/core/themes/themes.dart';
// import 'package:novo_website/features/predictions/presentation/screens/blood_sugar_screen.dart';
// import 'package:novo_website/features/predictions/presentation/screens/complete_screen.dart';
// import 'package:novo_website/features/predictions/presentation/screens/confirmation_screen.dart';
// import 'package:novo_website/features/predictions/presentation/screens/current_dose.dart';
// import 'package:novo_website/features/predictions/presentation/screens/diagnosis_date_screen.dart';
// import 'package:novo_website/features/predictions/presentation/screens/medication_selection_screen.dart';
// import 'package:novo_website/features/predictions/presentation/screens/sex_screen.dart';
// import 'package:novo_website/features/predictions/presentation/screens/startingdate_and_dose_screen.dart';
// import 'package:novo_website/features/predictions/presentation/screens/supplementry_screen.dart';
// import 'package:novo_website/features/predictions/presentation/screens/weight_screen.dart';
// import 'package:novo_website/features/predictions/utils/focus_manager.dart';
// import 'package:novo_website/features/predictions/utils/form_validation_manager.dart';
//
// import 'prediction_screen.dart';
//
// class QuestionnaireScreen extends StatefulWidget {
//   const QuestionnaireScreen({super.key});
//
//   @override
//   State<QuestionnaireScreen> createState() => _QuestionnaireScreenState();
// }
//
// class _QuestionnaireScreenState extends State<QuestionnaireScreen> {
//   int _currentPageIndex = 0;
//   final int _totalPages =
//       10; // Reduced from 10 to 9 as we removed YearOfBirthScreen
//   final PageController _pageController = PageController();
//
//   final GlobalKey<FormState> _bloodSugarFormKey = GlobalKey<FormState>();
//   final GlobalKey<FormState> _diagnosisDateFormKey = GlobalKey<FormState>();
//   final GlobalKey<FormState> _startDateFormKey = GlobalKey<FormState>();
//   final GlobalKey<FormState> _currentDoseFormKey = GlobalKey<FormState>();
//   final GlobalKey<FormState> _weightFormKey = GlobalKey<FormState>();
//
//   final FocusNode _a1cFocusNode = FocusNode();
//   final FocusNode _doseDurationFocusNode = FocusNode();
//   final FocusNode _startWeightFocusNode = FocusNode();
//
//   // Store answers
//   final Map<String, dynamic> _answers = {
//     'yearOfBirth': 1999, // Set default year of birth to 1999
//   };
//   bool _dontShowAgain = false;
//
//   @override
//   void dispose() {
//     _pageController.dispose();
//     _a1cFocusNode.dispose();
//     _doseDurationFocusNode.dispose();
//     _startWeightFocusNode.dispose();
//     _pageController.dispose();
//     super.dispose();
//   }
//
//   bool _validateCurrentForm() {
//     return FormValidationManager.validateCurrentForm(
//       currentPageIndex: _currentPageIndex,
//       bloodSugarFormKey: _bloodSugarFormKey,
//       diagnosisDateFormKey: _diagnosisDateFormKey,
//       startDateFormKey: _startDateFormKey,
//       doseDurationFormKey: _currentDoseFormKey,
//       weightFormKey: _weightFormKey,
//       yearOfBirthFormKey: null, // We no longer have this form key
//     );
//   }
//
//   void _goToNextScreen() {
//     // Validate the current form before proceeding
//     if (_validateCurrentForm()) {
//       if (_currentPageIndex < _totalPages - 1) {
//         setState(() {
//           _currentPageIndex++;
//         });
//         _pageController.animateToPage(
//           _currentPageIndex,
//           duration: const Duration(milliseconds: 300),
//           curve: Curves.easeInOut,
//         );
//
//         WidgetsBinding.instance.addPostFrameCallback((_) {
//           _setFocusForCurrentPage();
//         });
//       }
//     }
//   }
//
//   void _goToPreviousScreen() {
//     if (_currentPageIndex > 0) {
//       setState(() {
//         _currentPageIndex--;
//       });
//       _pageController.animateToPage(
//         _currentPageIndex,
//         duration: const Duration(milliseconds: 300),
//         curve: Curves.easeInOut,
//       );
//
//       WidgetsBinding.instance.addPostFrameCallback((_) {
//         _setFocusForCurrentPage();
//       });
//     }
//   }
//
//   void _setFocusForCurrentPage() {
//     CustomFocusManager.setFocusForPage(
//       currentPageIndex: _currentPageIndex,
//       a1cFocusNode: _a1cFocusNode,
//       doseDurationFocusNode: _doseDurationFocusNode,
//       startWeightFocusNode: _startWeightFocusNode,
//       yearOfBirthFocusNode: null, // We no longer have this focus node
//       context: context,
//     );
//   }
//
//   void _updateAnswers(Map<String, dynamic> newAnswers) {
//     setState(() {
//       _answers.addAll(newAnswers);
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<ThemeBloc, ThemeState>(
//       builder: (context, themeState) {
//         final isDarkMode = themeState.themeData == AppThemes.darkTheme;
//         return Scaffold(
//           appBar: AppBar(
//             backgroundColor: const Color(0xFF0F2B7A),
//             elevation: 0,
//             iconTheme: const IconThemeData(color: Colors.white),
//             leading: _currentPageIndex > 0
//                 ? IconButton(
//                     icon: const Icon(Icons.arrow_back, color: Colors.white),
//                     onPressed: _goToPreviousScreen,
//                   )
//                 : null,
//             title: LinearProgressIndicator(
//               value: (_currentPageIndex + 1) / _totalPages,
//               backgroundColor: Colors.white.withOpacity(0.3),
//               valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
//             ),
//             toolbarHeight: 80,
//             centerTitle: true,
//           ),
//           body: PageView(
//             controller: _pageController,
//             physics: const NeverScrollableScrollPhysics(),
//             children: [
//               BloodSugarScreen(
//                 answers: _answers,
//                 onAnswersChanged: _updateAnswers,
//                 onNext: _goToNextScreen,
//                 formKey: _bloodSugarFormKey,
//                 a1cFocusNode: _a1cFocusNode,
//               ),
//               DiagnosisDateScreen(
//                 answers: _answers,
//                 onAnswersChanged: _updateAnswers,
//                 onNext: _goToNextScreen,
//                 formKey: _diagnosisDateFormKey,
//               ),
//               MedicationSelectionScreen(
//                 answers: _answers,
//                 onAnswersChanged: _updateAnswers,
//                 onNext: _goToNextScreen,
//               ),
//               StartingDateAndDoseScreen(
//                 answers: _answers,
//                 onAnswersChanged: _updateAnswers,
//                 onNext: _goToNextScreen,
//                 formKey: _startDateFormKey,
//               ),
//               CurrentDoseScreen(
//                 answers: _answers,
//                 onAnswerChanged: _updateAnswers,
//                 onNext: _goToNextScreen,
//                 formKey: _currentDoseFormKey,
//                 doseDurationFocusNode: _doseDurationFocusNode,
//               ),
//               SupplementaryMedicationsScreen(
//                 answers: _answers,
//                 onAnswerChanged: _updateAnswers,
//                 onNext: _goToNextScreen,
//               ),
//               QuestionWeightScreen(
//                 answers: _answers,
//                 onAnswerChanged: _updateAnswers,
//                 onNext: _goToNextScreen,
//                 formKey: _weightFormKey,
//                 startWeightFocusNode: _startWeightFocusNode,
//               ),
//               SexScreen(
//                 answers: _answers,
//                 onAnswersChanged: _updateAnswers,
//                 onNext: _goToNextScreen,
//               ),
//               CompletionScreen(
//                 onNext: _goToNextScreen,
//               ),
//               ConfirmationScreen(
//                 answers: _answers,
//                 dontShowAgain: _dontShowAgain,
//                 onDontShowAgainChanged: (value) {
//                   setState(() {
//                     _dontShowAgain = value;
//                   });
//                 },
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:novo_website/core/themes/theme_bloc.dart';
import 'package:novo_website/core/themes/themes.dart';
import 'package:novo_website/features/predictions/presentation/screens/blood_sugar_screen.dart';
import 'package:novo_website/features/predictions/presentation/screens/complete_screen.dart';
import 'package:novo_website/features/predictions/presentation/screens/confirmation_screen.dart';
import 'package:novo_website/features/predictions/presentation/screens/current_dose.dart';
import 'package:novo_website/features/predictions/presentation/screens/diagnosis_date_screen.dart';
import 'package:novo_website/features/predictions/presentation/screens/dose_comparison_screen.dart';
import 'package:novo_website/features/predictions/presentation/screens/sex_screen.dart';
import 'package:novo_website/features/predictions/presentation/screens/startingdate_and_dose_screen.dart';
import 'package:novo_website/features/predictions/presentation/screens/supplementry_screen.dart';
import 'package:novo_website/features/predictions/presentation/screens/weight_screen.dart';
import 'package:novo_website/features/predictions/utils/focus_manager.dart';
import 'package:novo_website/features/predictions/utils/form_validation_manager.dart';

import 'prediction_screen.dart';

class QuestionnaireScreen extends StatefulWidget {
  const QuestionnaireScreen({super.key});

  @override
  State<QuestionnaireScreen> createState() => _QuestionnaireScreenState();
}

class _QuestionnaireScreenState extends State<QuestionnaireScreen> {
  int _currentPageIndex = 0;
  final int _totalPages =
      10; // Updated to 9 after removing MedicationSelectionScreen
  final PageController _pageController = PageController();

  final GlobalKey<FormState> _bloodSugarFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> _diagnosisDateFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> _startDateFormKey = GlobalKey<FormState>();

  // final GlobalKey<FormState> _currentDoseFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> _weightFormKey = GlobalKey<FormState>();

  final FocusNode _a1cFocusNode = FocusNode();
  final FocusNode _doseDurationFocusNode = FocusNode();
  final FocusNode _startWeightFocusNode = FocusNode();

  // Store answers
  final Map<String, dynamic> _answers = {
    'yearOfBirth': 1999,
    'selectedMedication': 'Rybelsus' // Set default year of birth to 1999
  };
  bool _dontShowAgain = false;

  @override
  void dispose() {
    _pageController.dispose();
    _a1cFocusNode.dispose();
    _doseDurationFocusNode.dispose();
    _startWeightFocusNode.dispose();
    _pageController.dispose();
    super.dispose();
  }

  bool _validateCurrentForm() {
    return FormValidationManager.validateCurrentForm(
      currentPageIndex: _currentPageIndex,
      bloodSugarFormKey: _bloodSugarFormKey,
      diagnosisDateFormKey: _diagnosisDateFormKey,
      startDateFormKey: _startDateFormKey,
      // doseDurationFormKey: _currentDoseFormKey,
      weightFormKey: _weightFormKey,
      yearOfBirthFormKey: null, // We no longer have this form key
    );
  }

  void _goToNextScreen() {
    // Validate the current form before proceeding
    if (_validateCurrentForm()) {
      if (_currentPageIndex < _totalPages - 1) {
        setState(() {
          _currentPageIndex++;
        });
        _pageController.animateToPage(
          _currentPageIndex,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );

        WidgetsBinding.instance.addPostFrameCallback((_) {
          _setFocusForCurrentPage();
        });
      }
    }
  }

  void _goToPreviousScreen() {
    if (_currentPageIndex > 0) {
      setState(() {
        _currentPageIndex--;
      });
      _pageController.animateToPage(
        _currentPageIndex,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );

      WidgetsBinding.instance.addPostFrameCallback((_) {
        _setFocusForCurrentPage();
      });
    }
  }

  void _setFocusForCurrentPage() {
    CustomFocusManager.setFocusForPage(
      currentPageIndex: _currentPageIndex,
      a1cFocusNode: _a1cFocusNode,
      doseDurationFocusNode: _doseDurationFocusNode,
      startWeightFocusNode: _startWeightFocusNode,
      yearOfBirthFocusNode: null,
      // We no longer have this focus node
      context: context,
    );
  }

  void _updateAnswers(Map<String, dynamic> newAnswers) {
    setState(() {
      _answers.addAll(newAnswers);
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, themeState) {
        final isDarkMode = themeState.themeData == AppThemes.darkTheme;
        return Scaffold(
          appBar: AppBar(
            backgroundColor: const Color(0xFF0F2B7A),
            elevation: 0,
            iconTheme: const IconThemeData(color: Colors.white),
            leading: _currentPageIndex > 0
                ? IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: _goToPreviousScreen,
                  )
                : null,
            title: LinearProgressIndicator(
              value: (_currentPageIndex + 1) / _totalPages,
              backgroundColor: Colors.white.withOpacity(0.3),
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
            ),
            toolbarHeight: 80,
            centerTitle: true,
          ),
          body: PageView(
            controller: _pageController,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              DoseComparisonScreen(
                answers: _answers,
                onAnswersChanged: _updateAnswers,
                onNext: _goToNextScreen,
              ),
              BloodSugarScreen(
                answers: _answers,
                onAnswersChanged: _updateAnswers,
                onNext: _goToNextScreen,
                formKey: _bloodSugarFormKey,
                a1cFocusNode: _a1cFocusNode,
              ),
              DiagnosisDateScreen(
                answers: _answers,
                onAnswersChanged: _updateAnswers,
                onNext: _goToNextScreen,
                formKey: _diagnosisDateFormKey,
              ),
              // MedicationSelectionScreen removed
              StartingDateAndDoseScreen(
                answers: _answers,
                onAnswersChanged: _updateAnswers,
                onNext: _goToNextScreen,
                formKey: _startDateFormKey,
                showStartingDoes: false,
              ),
              // CurrentDoseScreen(
              //   answers: _answers,
              //   onAnswerChanged: _updateAnswers,
              //   onNext: _goToNextScreen,
              //   formKey: _currentDoseFormKey,
              //   doseDurationFocusNode: _doseDurationFocusNode,
              // ),
              SupplementaryMedicationsScreen(
                answers: _answers,
                onAnswerChanged: _updateAnswers,
                onNext: _goToNextScreen,
              ),
              QuestionWeightScreen(
                answers: _answers,
                onAnswerChanged: _updateAnswers,
                onNext: _goToNextScreen,
                formKey: _weightFormKey,
                startWeightFocusNode: _startWeightFocusNode,
              ),
              SexScreen(
                answers: _answers,
                onAnswersChanged: _updateAnswers,
                onNext: _goToNextScreen,
              ),
              CompletionScreen(
                onNext: _goToNextScreen,
              ),
              ConfirmationScreen(
                answers: _answers,
                dontShowAgain: _dontShowAgain,
                onDontShowAgainChanged: (value) {
                  setState(() {
                    _dontShowAgain = value;
                  });
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
