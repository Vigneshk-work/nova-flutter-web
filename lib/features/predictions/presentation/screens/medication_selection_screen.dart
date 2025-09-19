import 'package:flutter/material.dart';
import 'package:novo_website/features/predictions/presentation/widgets/question_card_widget.dart';

class MedicationSelectionScreen extends StatefulWidget {
  final Map<String, dynamic> answers;
  final Function(Map<String, dynamic>) onAnswersChanged;
  final Function() onNext;

  const MedicationSelectionScreen({
    super.key,
    required this.answers,
    required this.onAnswersChanged,
    required this.onNext,
  });

  @override
  State<MedicationSelectionScreen> createState() =>
      _MedicationSelectionScreenState();
}

class _MedicationSelectionScreenState extends State<MedicationSelectionScreen> {
  String? selectedMedication;

  @override
  void initState() {
    super.initState();
    selectedMedication = widget.answers['selectedMedication'];
    selectedMedication = 'Rybelsus';
  }

  void _selectMedication(String medication) {
    setState(() {
      selectedMedication = medication;
    });

    final newAnswers = Map<String, dynamic>.from(widget.answers);
    newAnswers['selectedMedication'] = medication;
    // Clear current dose when medication changes to avoid conflicts
    newAnswers.remove('currentDose');
    widget.onAnswersChanged(newAnswers);
  }

  @override
  Widget build(BuildContext context) {
    final isValid = selectedMedication != null;

    return QuestionCard(
      icon: Icons.medication_outlined,
      question: 'Which medication are you being treated with?',
      questionHighlight: 'medication',
      isRequired: true,
      content: Column(
        children: [
          const SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // _MedicationButton(
              //   medication: 'Ozempic',
              //   isSelected: selectedMedication == 'Ozempic',
              //   onSelected: () => _selectMedication('Ozempic'),
              // ),
              const SizedBox(width: 20),
              _MedicationButton(
                medication: 'Rybelsus',
                isSelected: selectedMedication == 'Rybelsus',
                onSelected: () => _selectMedication('Rybelsus'),
              ),
            ],
          ),
        ],
      ),
      buttonText: 'Next',
      onButtonPressed: widget.onNext,
      isButtonEnabled: isValid,
    );
  }
}

class _MedicationButton extends StatelessWidget {
  final String medication;
  final bool isSelected;
  final VoidCallback onSelected;

  const _MedicationButton({
    required this.medication,
    required this.isSelected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onSelected,
      child: Container(
        width: 120,
        height: 50,
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF2962FF) : Colors.transparent,
          border: Border.all(
            color: const Color(0xFF2962FF),
            width: 2,
          ),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Center(
          child: Text(
            medication,
            style: TextStyle(
              fontFamily: 'Apis',
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: isSelected ? Colors.white : const Color(0xFF2962FF),
            ),
          ),
        ),
      ),
    );
  }
}
