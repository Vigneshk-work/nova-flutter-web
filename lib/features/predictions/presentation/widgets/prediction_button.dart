import 'package:flutter/material.dart';

class ActionButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color backgroundColor;
  final Color textColor;
  final IconData? iconData;
  final double fontSize;
  final EdgeInsetsGeometry padding;

  const ActionButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.backgroundColor = const Color(0xFF0F2B7A),
    this.textColor = Colors.white,
    this.iconData = Icons.arrow_forward,
    this.fontSize = 18,
    this.padding = const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: textColor,
        padding: padding,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            text,
            style: TextStyle(
              fontSize: fontSize,
              fontFamily: 'Apis'
            ),
          ),
          if (iconData != null) ...[
            const SizedBox(width: 8),
            Icon(iconData, color: Colors.white,),
          ],
        ],
      ),
    );
  }
}