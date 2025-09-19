import 'package:flutter/material.dart';

class BulletItem extends StatelessWidget {
  final String text;
  final bool isDarkMode;

  const BulletItem({Key? key, required this.text, required this.isDarkMode})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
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
}
