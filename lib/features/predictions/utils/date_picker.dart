import 'package:flutter/material.dart';

class DatePickerUtil {
  static Future<void> showCustomDatePicker({
    required BuildContext context,
    required Function(DateTime) onDateSelected,
    required Map<String, dynamic> answers,
    DateTime? maximumDate,
  }) async {
    // Calculate one year back from today
    final DateTime now = DateTime.now();
    final DateTime oneYearBack = DateTime(now.year - 1, now.month, now.day);

    DateTime? minimumDate = oneYearBack; // Default to one year back

    // Check if diagnosis date exists and is more recent than one year back
    if (answers['diagnosisYear'] != null && answers['diagnosisMonth'] != null) {
      try {
        final int diagnosisYear =
            int.parse(answers['diagnosisYear'].toString());
        final int diagnosisMonth =
            int.parse(answers['diagnosisMonth'].toString());
        final DateTime diagnosisDate = DateTime(diagnosisYear, diagnosisMonth);

        // Use the more recent date between one year back and diagnosis date
        if (diagnosisDate.isAfter(oneYearBack)) {
          minimumDate = diagnosisDate;
        }
      } catch (e) {
        // If parsing fails, keep one year back as minimum date
        minimumDate = oneYearBack;
      }
    }

    DateTime initialDate;

    if (answers['startDate'] != null) {
      try {
        initialDate = DateTime.parse(answers['startDate'].toString());
      } catch (e) {
        initialDate = now;
      }
    } else {
      initialDate = now;
    }

    // Ensure initial date is not before minimum date
    if (initialDate.isBefore(minimumDate)) {
      initialDate = minimumDate;
    }

    // Use maximumDate if provided, otherwise use now
    final DateTime lastDate = maximumDate ?? now;

    if (initialDate.isAfter(lastDate)) {
      initialDate = lastDate;
    }

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: minimumDate, // Use calculated minimum date
      lastDate: lastDate,
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: const Color(0xFF0F2B7A),
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Colors.black,
            ),
            dialogBackgroundColor: Colors.white,
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      onDateSelected(picked);
    }
  }
}
