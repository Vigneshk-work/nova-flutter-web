import 'package:flutter/material.dart';

/// Base class for all questionnaire buttons with common styling and behavior
class BaseQuestionnaireButton extends StatelessWidget {
  final bool isSelected;
  final VoidCallback onTap;
  final Widget child;
  final double? width;
  final double? height;
  final BorderRadius? borderRadius;

  const BaseQuestionnaireButton({
    Key? key,
    required this.isSelected,
    required this.onTap,
    required this.child,
    this.width,
    this.height = 50,
    this.borderRadius,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          border: Border.all(
            // color: isSelected ? (Colors.blue[700]!) : Colors.blue[200]!,
            color: Color(0xFF0F2B7A),
            width: isSelected ? 2 : 1,
          ),
          borderRadius: borderRadius ?? BorderRadius.circular(8),
          color: isSelected ? (Color(0xFF0F2B7A)) : Colors.white,
        ),
        alignment: Alignment.center,
        child: child,
      ),
    );
  }
}
