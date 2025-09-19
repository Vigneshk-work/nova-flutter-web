import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class MonthNavigator extends StatelessWidget {
  final DateTime selectedMonth;
  final ValueChanged<DateTime> onMonthChanged;

  const MonthNavigator({
    super.key,
    required this.selectedMonth,
    required this.onMonthChanged,
  });

  void _changeMonth(bool next) {
    final newMonth = DateTime(
      selectedMonth.year,
      selectedMonth.month + (next ? 1 : -1),
    );
    onMonthChanged(newMonth);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(onPressed: () => _changeMonth(false), icon: const Icon(Icons.chevron_left)),
        Text(DateFormat.yMMMM().format(selectedMonth), style: Theme.of(context).textTheme.titleMedium),
        IconButton(onPressed: () => _changeMonth(true), icon: const Icon(Icons.chevron_right)),
      ],
    );
  }
}
