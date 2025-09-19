import 'package:flutter/material.dart';
import 'package:novo_website/features/predictions/presentation/widgets/base_button.dart';

class DoseButton extends StatelessWidget {
  final dynamic dose;
  final bool isSelected;
  final Function(dynamic) onSelected;

  const DoseButton({
    Key? key,
    required this.dose,
    required this.isSelected,
    required this.onSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BaseQuestionnaireButton(
      isSelected: isSelected,
      onTap: () => onSelected(dose),
      width: 60,
      height: 60,
      borderRadius: BorderRadius.circular(12),
      child: Text(
        dose.toString(),
        style: TextStyle(
          fontFamily: 'Apis',
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: isSelected ? Colors.white : Color(0xFF0F2B7A),
        ),
      ),
    );
  }
}
