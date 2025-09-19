class CustomDateUtils {
  static final List<String> months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December'
  ];

  static String getMonthName(int month) {
    if (month < 1 || month > 12) return '';
    return months[month - 1];
  }

  static int getMonthNumber(String monthName) {
    return months.indexOf(monthName) + 1;
  }

  static String formatDate(String? isoDateString) {
    if (isoDateString == null) return 'Select a date';

    try {
      final DateTime date = DateTime.parse(isoDateString);
      return '${date.day} ${getMonthName(date.month)} ${date.year}';
    } catch (e) {
      return 'Select a date';
    }
  }

  static int calculateMaxWeeks(String? rybStartDate) {
    if ( rybStartDate == null) return 52;

    try {
      final startDate = DateTime.parse(rybStartDate);
      final today = DateTime.now();
      final differenceInDays = today.difference(startDate).inDays;
      return differenceInDays ~/ 7;
    } catch (e) {
      return 52;
    }
  }



   /// Calculate weeks between a start date and today
  static int calculateWeeksBetween(DateTime? startDate) {
    if (startDate == null) {
      return 0;
    }
    
    final today = DateTime.now();
    final difference = today.difference(startDate);
    
    // Calculate weeks (rounded down to nearest whole week)
    return (difference.inDays / 7).floor();
  }

  /// Format the duration as weeks string for display
  static String formatWeeksDuration(DateTime? startDate) {
    if (startDate == null) {
      return 'Not specified';
    }
    
    final weeks = calculateWeeksBetween(startDate);
    
    if (weeks <= 0) {
      return 'Less than a week';
    } else if (weeks == 1) {
      return '1';
    } else {
      return '$weeks';
    }
  }


 static DateTime calculateStartDate(int weeks) {
  if (weeks > 0) {
    final today = DateTime.now();
    // Subtract the number of weeks from today to get the start date

    final startDate = today.subtract(Duration(days: 7 * weeks));

    // Make sure we're storing a clean date without milliseconds/microseconds
    final cleanDate = DateTime(startDate.year, startDate.month, startDate.day);

    return cleanDate;

    // Add the calculated date to the answers
  }
  return DateTime.now();
}
}
