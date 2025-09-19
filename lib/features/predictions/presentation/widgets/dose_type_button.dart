import 'package:flutter/material.dart';
import 'package:novo_website/features/predictions/presentation/widgets/base_button.dart';

class DoseTypeButton extends StatelessWidget {
  final String dose;
  final bool isSelected;
  final Function(String) onSelected;

  const DoseTypeButton({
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
      height: 50,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Text(
          dose,
          style: TextStyle(
            fontFamily: 'Apis',
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: isSelected ? Colors.white : Colors.blue[700],
          ),
        ),
      ),
    );
  }
}
