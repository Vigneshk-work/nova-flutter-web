// import 'package:flutter/material.dart';
//
// class CustomFocusManager {
//   static void setFocusForPage({
//     required int currentPageIndex,
//     required FocusNode? a1cFocusNode,
//     required FocusNode? doseDurationFocusNode,
//     required FocusNode? startWeightFocusNode,
//     required FocusNode? yearOfBirthFocusNode,
//     required BuildContext context,
//   }) {
//     switch (currentPageIndex) {
//       case 0: // Blood Sugar Screen
//         a1cFocusNode?.requestFocus();
//         break;
//       case 5: // Dose Duration Screen
//         doseDurationFocusNode?.requestFocus();
//         break;
//       case 6: // Weight Screen
//         startWeightFocusNode?.requestFocus();
//         break;
//       case 7: // Year of Birth Screen
//         yearOfBirthFocusNode?.requestFocus();
//         break;
//       default:
//         FocusScope.of(context).unfocus();
//         break;
//     }
//   }
// }
import 'package:flutter/material.dart';

class CustomFocusManager {
  static void setFocusForPage({
    required int currentPageIndex,
    required FocusNode? a1cFocusNode,
    required FocusNode? doseDurationFocusNode,
    required FocusNode? startWeightFocusNode,
    required FocusNode?
        yearOfBirthFocusNode, // Keep parameter for backward compatibility
    required BuildContext context,
  }) {
    print("currentPageIndex ==> $currentPageIndex");
    switch (currentPageIndex) {
      case 1: // Blood Sugar Screen
        a1cFocusNode?.requestFocus();
        break;
      case 5: // Dose Duration Screen
        doseDurationFocusNode?.requestFocus();
        break;
      case 7: // Weight Screen
        startWeightFocusNode?.requestFocus();
        break;
      // Remove case for Year of Birth Screen since it's no longer needed
      default:
        FocusScope.of(context).unfocus();
        break;
    }
  }
}
