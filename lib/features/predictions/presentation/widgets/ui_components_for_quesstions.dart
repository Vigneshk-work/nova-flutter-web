import 'package:flutter/material.dart';

class UIComponents {
  // Custom Dose Button
  static Widget buildDoseButton(
      {required int dose,
      required bool isDarkMode,
      required bool isSelected,
      required Function(int) onTap}) {
    return InkWell(
      onTap: () => onTap(dose),
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected
                ? (isDarkMode ? Colors.amber : Colors.blue[700]!)
                : Colors.blue[200]!,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(12),
          color: isSelected
              ? (isDarkMode ? Colors.amber : Colors.blue[700])
              : Colors.white,
        ),
        alignment: Alignment.center,
        child: Text(
          dose.toString(),
          style: TextStyle(
            fontFamily: 'Apis',
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: isSelected
                ? Colors.white
                : isDarkMode
                    ? Colors.amber
                    : Colors.blue[700],
          ),
        ),
      ),
    );
  }

  // Count Button
  static Widget buildCountButton(
      {required int count,
      required bool isDarkMode,
      required bool isSelected,
      required Function(int) onTap}) {
    return InkWell(
      onTap: () => onTap(count),
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected
                ? (isDarkMode ? Colors.amber : Colors.blue[700]!)
                : Colors.blue[200]!,
            width: isSelected ? 0 : 1,
          ),
          borderRadius: BorderRadius.circular(8),
          color: isSelected
              ? (isDarkMode ? Colors.amber : Colors.blue[700])
              : Colors.white,
        ),
        alignment: Alignment.center,
        child: Text(
          count.toString(),
          style: TextStyle(
            fontFamily: 'Apis',
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: isSelected
                ? Colors.white
                : isDarkMode
                    ? Colors.amber
                    : Colors.blue[700],
          ),
        ),
      ),
    );
  }

  // Sex Selection Button
  static Widget buildSexButton(
      {required String sex,
      required bool isDarkMode,
      required bool isSelected,
      required Function(String) onTap}) {
    return InkWell(
      onTap: () => onTap(sex),
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected
                ? (isDarkMode ? Colors.amber : Colors.blue[700]!)
                : Colors.blue[200]!,
            width: 1,
          ),
          borderRadius: BorderRadius.circular(8),
          color: isSelected
              ? (isDarkMode ? Colors.amber : Colors.blue[700])
              : Colors.white,
        ),
        alignment: Alignment.center,
        child: Text(
          sex,
          style: TextStyle(
            fontFamily: 'Apis',
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: isSelected
                ? Colors.white
                : isDarkMode
                    ? Colors.amber
                    : Colors.blue[700],
          ),
        ),
      ),
    );
  }

  // Bullet Item
  static Widget buildBulletItem(
      {required String text, required bool isDarkMode}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('• ',
              style: TextStyle(
                  fontFamily: 'Apis',
                  fontWeight: FontWeight.bold,
                  color: isDarkMode ? Colors.white : Colors.black)),
          Expanded(
              child: Text(
            text,
            style: TextStyle(
                fontFamily: 'Apis',
                fontSize: 14,
                color: isDarkMode ? Colors.white : Colors.black),
          )),
        ],
      ),
    );
  }

  // Helper for highlighting text
  static List<TextSpan> buildHighlightedText(
      String fullText, String highlight, bool isRequired) {
    if (highlight.isEmpty || !fullText.contains(highlight)) {
      return [TextSpan(text: fullText)];
    }

    final int startIndex = fullText.indexOf(highlight);
    final int endIndex = startIndex + highlight.length;

    return [
      if (startIndex > 0) TextSpan(text: fullText.substring(0, startIndex)),
      TextSpan(
        text: highlight,
        style: TextStyle(
          fontFamily: 'Apis',
          fontWeight: FontWeight.bold,
          color: Color(0xFF0F2B7A),
        ),
      ),
      if (endIndex < fullText.length)
        TextSpan(text: fullText.substring(endIndex)),
      if (isRequired) const TextSpan(text: '*'),
    ];
  }
}
