import 'package:flutter/material.dart';
import 'package:novo_website/features/predictions/presentation/widgets/gender_button.dart';
import 'package:novo_website/features/predictions/presentation/widgets/question_card_widget.dart';

class SexScreen extends StatelessWidget {
  final Map<String, dynamic> answers;
  final Function(Map<String, dynamic>) onAnswersChanged;
  final VoidCallback onNext;
  final bool isEdit;

  const SexScreen(
      {Key? key,
      required this.answers,
      required this.onAnswersChanged,
      required this.onNext,
      this.isEdit = false})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isValid = answers['sex'] != null;

    return QuestionCard(
      icon: Icons.people_alt_outlined,
      question: 'What is the patient’s gender (from birth)?',
      questionHighlight: 'gender',
      isRequired: true,
      content: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                  child: GenderButton(
                gender: "Female",
                isSelected: answers['sex'] == 'Female',
                onSelected: (String value) {
                  onAnswersChanged({'sex': "Female"});
                },
              )),
              const SizedBox(width: 16),
              Expanded(
                  child: GenderButton(
                gender: "Male",
                isSelected: answers['sex'] == 'Male',
                onSelected: (String value) {
                  onAnswersChanged({'sex': "Male"});
                },
              )),
            ],
          ),
          const SizedBox(height: 50),
          Divider(color: Colors.grey[300]),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Knowing your biological gender is necessary to make personal and realistic predictions.',
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontFamily: 'Apis', fontSize: 14, color: Colors.black54),
            ),
          ),
        ],
      ),
      buttonText: isEdit ? 'Save' : 'Next',
      onButtonPressed: onNext,
      isButtonEnabled: isValid,
    );
  }
}
