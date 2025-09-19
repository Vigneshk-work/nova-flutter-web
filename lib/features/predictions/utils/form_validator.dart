class FormValidators {
  // Blood sugar validation
  static String? validateBloodSugar(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter a value';
    }
    final double? parsedValue = double.tryParse(value);
    if (parsedValue == null) {
      return 'Enter a valid number';
    }
    if (parsedValue < 3.0 || parsedValue > 15.0) {
      return 'Value must be between 3 to 15';
    }
    return null;
  }

  // Year validation
  static String? validateYear(String? value,
      {int? minYear = 1900, int? maxYear}) {
    final int currentYear = DateTime.now().year;
    final int effectiveMaxYear = maxYear ?? currentYear;

    if (value == null || value.isEmpty) {
      return 'Please enter a year';
    }
    final int? parsedValue = int.tryParse(value);
    if (parsedValue == null) {
      return 'Enter a valid year';
    }
    if (parsedValue < minYear! || parsedValue > effectiveMaxYear) {
      return 'Year must be between $minYear to $effectiveMaxYear';
    }
    return null;
  }

  // Duration validation
  static String? validateDoseDuration(String? value, {int? maxWeeks}) {
    if (value == null || value.isEmpty) {
      return 'Please enter a value';
    }

    final int? parsedValue = int.tryParse(value);
    if (parsedValue == null) {
      return 'Invalid number';
    }
    if (parsedValue < 1) {
      return 'Must be at least 1';
    }
    if (maxWeeks != null && parsedValue > maxWeeks) {
      return 'Cannot exceed $maxWeeks weeks (time since starting the GLP-1 treatment)';
    }
    if (parsedValue > 52) {
      return 'Cannot exceed 52 weeks';
    }
    return null;
  }

  // Weight validation
  static String? validateWeight(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter a value';
    }
    final double? parsedValue = double.tryParse(value);
    if (parsedValue == null) {
      return 'Invalid number';
    }
    if (parsedValue < 40.0 || parsedValue > 500.0) {
      return 'Weight must be between 40 to 500';
    }
    return null;
  }

  // Check if date is in future
  static bool isDateInFuture(int? year, int? month) {
    if (year == null || month == null) {
      return false;
    }
    final currentYear = DateTime.now().year;
    final currentMonth = DateTime.now().month;

    if (year > currentYear) {
      return true;
    }
    if (year == currentYear && month > currentMonth) {
      return true;
    }
    return false;
  }
}
