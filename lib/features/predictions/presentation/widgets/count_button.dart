import 'package:flutter/material.dart';
import 'package:novo_website/features/predictions/presentation/widgets/base_button.dart';

class CountButton extends StatelessWidget {
  final int count;
  final bool isSelected;
  final Function(int) onSelected;

  const CountButton({
    Key? key,
    required this.count,
    required this.isSelected,
    required this.onSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BaseQuestionnaireButton(
      isSelected: isSelected,
      onTap: () => onSelected(count),
      width: 60,
      height: 60,
      child: Text(
        count.toString(),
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
