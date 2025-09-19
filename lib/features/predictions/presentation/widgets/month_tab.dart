import 'package:flutter/material.dart';
class MonthTab extends StatelessWidget {
  final String month;
  final String year;
  final bool isSelected;

  const MonthTab({super.key, required this.month, required this.year, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
      decoration: BoxDecoration(
        color: isSelected ? Colors.indigo[900] : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text(
            month,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: isSelected ? Colors.white : Colors.grey[600],
            ),
          ),
          Text(
            year,
            style: TextStyle(
              fontSize: 11,
              color: isSelected ? Colors.white.withOpacity(0.8) : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
