import 'package:flutter/material.dart';
import 'package:novo_website/features/predictions/presentation/widgets/count_button.dart';
import 'package:novo_website/features/predictions/presentation/widgets/question_card_widget.dart';

class SupplementaryMedicationsScreen extends StatefulWidget {
  final Map<String, dynamic> answers;
  final Function(Map<String, dynamic>) onAnswerChanged;
  final VoidCallback onNext;
  final bool isEdit;

  const SupplementaryMedicationsScreen({
    Key? key,
    required this.answers,
    required this.onAnswerChanged,
    required this.onNext,
    this.isEdit = false,
  }) : super(key: key);

  @override
  State<SupplementaryMedicationsScreen> createState() =>
      _SupplementaryMedicationsScreenState();
}

class _SupplementaryMedicationsScreenState
    extends State<SupplementaryMedicationsScreen> {
  bool get isValid => widget.answers['conMeds'] != null;

  @override
  Widget build(BuildContext context) {
    return QuestionCard(
      icon: Icons.medication_outlined,
      question:
          'How many supplementary diabetes medications is the patient currently taking?',
      questionHighlight: 'supplementary',
      isRequired: true,
      content: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CountButton(
                count: 0,
                isSelected: widget.answers['conMeds'] == 0,
                onSelected: (int) {
                  widget.onAnswerChanged({'conMeds': 0});
                },
              ),
              const SizedBox(width: 12),
              CountButton(
                count: 1,
                isSelected: widget.answers['conMeds'] == 1,
                onSelected: (int) {
                  widget.onAnswerChanged({'conMeds': 1});
                },
              ),
              const SizedBox(width: 12),
              CountButton(
                count: 2,
                isSelected: widget.answers['conMeds'] == 2,
                onSelected: (int) {
                  widget.onAnswerChanged({'conMeds': 2});
                },
              ),
              const SizedBox(width: 12),
              CountButton(
                count: 3,
                isSelected: widget.answers['conMeds'] == 3,
                onSelected: (int) {
                  widget.onAnswerChanged({'conMeds': 3});
                },
              ),
            ],
          ),
        ],
      ),
      buttonText: widget.isEdit ? 'Save' : 'Next',
      onButtonPressed: widget.onNext,
      isButtonEnabled: isValid,
    );
  }
}
