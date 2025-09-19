// import 'package:flutter/material.dart';
//
// class FormValidationManager {
//   static bool validateCurrentForm({
//     required int currentPageIndex,
//     required GlobalKey<FormState>? bloodSugarFormKey,
//     required GlobalKey<FormState>? diagnosisDateFormKey,
//     required GlobalKey<FormState>? startDateFormKey,
//     required GlobalKey<FormState>? doseDurationFormKey,
//     required GlobalKey<FormState>? weightFormKey,
//     required GlobalKey<FormState>? yearOfBirthFormKey,
//   }) {
//     switch (currentPageIndex) {
//       case 0: // Blood Sugar Screen
//         return bloodSugarFormKey?.currentState?.validate() ?? false;
//       case 1: // Diagnosis Date Screen
//         return diagnosisDateFormKey?.currentState?.validate() ?? false;
//       case 2: // Starting Date and Dose Screen
//         return startDateFormKey?.currentState?.validate() ?? false;
//       case 3: // Dose Duration Screen
//         return doseDurationFormKey?.currentState?.validate() ?? false;
//       case 5: // Weight Screen
//         return weightFormKey?.currentState?.validate() ?? false;
//       case 6: // Year of Birth Screen
//         return yearOfBirthFormKey?.currentState?.validate() ?? false;
//       default:
//         return true; // No validation required for other screens
//     }
//   }
// }
import 'package:flutter/material.dart';

class FormValidationManager {
  static bool validateCurrentForm({
    required int currentPageIndex,
    required GlobalKey<FormState>? bloodSugarFormKey,
    required GlobalKey<FormState>? diagnosisDateFormKey,
    required GlobalKey<FormState>? startDateFormKey,
    // required GlobalKey<FormState>? doseDurationFormKey,
    required GlobalKey<FormState>? weightFormKey,
    required GlobalKey<FormState>?
        yearOfBirthFormKey, // Keep parameter for backward compatibility
  }) {
    switch (currentPageIndex) {
      case 1: // Blood Sugar Screen
        return bloodSugarFormKey?.currentState?.validate() ?? false;
      case 2: // Diagnosis Date Screen
        return diagnosisDateFormKey?.currentState?.validate() ?? false;
      case 3: // Starting Date and Dose Screen
        return startDateFormKey?.currentState?.validate() ?? false;
      // case 4: // Dose Duration Screen
      //   return doseDurationFormKey?.currentState?.validate() ?? false;
      case 5: // Weight Screen
        return weightFormKey?.currentState?.validate() ?? false;
      // Remove case 6 for Year of Birth Screen as it's no longer needed
      default:
        return true; // No validation required for other screens
    }
  }
}
