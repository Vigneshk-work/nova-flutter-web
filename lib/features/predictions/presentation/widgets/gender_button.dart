import 'package:flutter/material.dart';
import 'package:novo_website/features/predictions/presentation/widgets/base_button.dart';

class GenderButton extends StatelessWidget {
  final String gender;
  final bool isSelected;
  final Function(String) onSelected;

  const GenderButton({
    Key? key,
    required this.gender,
    required this.isSelected,
    required this.onSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BaseQuestionnaireButton(
      isSelected: isSelected,
      onTap: () => onSelected(gender),
      height: 50,
      child: Text(
        gender,
        style: TextStyle(
          fontFamily: 'Apis',
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: isSelected ? Colors.white : Colors.blue[700],
        ),
      ),
    );
  }
}
