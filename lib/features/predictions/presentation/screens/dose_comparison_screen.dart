import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:novo_website/features/predictions/presentation/widgets/dose_type_button.dart';
import 'package:novo_website/features/predictions/presentation/widgets/question_card_widget.dart';

class DoseComparisonScreen extends StatefulWidget {
  final Map<String, dynamic> answers;
  final Function(Map<String, dynamic>) onAnswersChanged;
  final Function() onNext;
  final bool isEdit;

  const DoseComparisonScreen(
      {super.key,
      required this.answers,
      required this.onAnswersChanged,
      required this.onNext,
      this.isEdit = false});

  @override
  State<DoseComparisonScreen> createState() => _DoseComparisonScreenState();
}

class _DoseComparisonScreenState extends State<DoseComparisonScreen> {
  @override
  Widget build(BuildContext context) {
    final isValid = widget.answers['doseType'] != null;

    return QuestionCard(
      icon: Icons.water_drop_outlined,
      question: 'Choose the dose of semaglutide for comparison',
      questionHighlight: 'dose comparison',
      isRequired: true,
      content: Column(
        children: [
          Center(
            child: IntrinsicWidth(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                      child: DoseTypeButton(
                    dose: "Oral 7 mg vs Injectible 0.5 mg",
                    isSelected: widget.answers['doseType'] ==
                        'Oral 7 mg vs Injectible 0.5 mg',
                    onSelected: (String value) {
                      widget.onAnswersChanged(
                          {'doseType': "Oral 7 mg vs Injectible 0.5 mg"});
                      widget.onAnswersChanged({'startingDose': 7});
                    },
                  )),
                  const SizedBox(width: 16),
                  Expanded(
                      child: DoseTypeButton(
                    dose: "Oral 14 mg vs Injectible 1 mg",
                    isSelected: widget.answers['doseType'] ==
                        'Oral 14 mg vs Injectible 1 mg',
                    onSelected: (String value) {
                      widget.onAnswersChanged(
                          {'doseType': "Oral 14 mg vs Injectible 1 mg"});
                      widget.onAnswersChanged({'startingDose': 14});
                    },
                  )),
                ],
              ),
            ),
          ),
          const SizedBox(height: 50),
          // Divider(color: Colors.grey[300]),
          // Padding(
          //   padding: const EdgeInsets.all(16.0),
          //   child: Text(
          //     'As part of the weekly check-ins we will ask you to confirm that the blood sugar level is actually the latest measurement done by your doctor.',
          //     textAlign: TextAlign.center,
          //     style: TextStyle(
          //         fontFamily: 'Apis', fontSize: 14, color: Colors.black54),
          //   ),
          // ),
        ],
      ),
      buttonText: widget.isEdit ? 'Save' : 'Next',
      onButtonPressed: widget.onNext,
      isButtonEnabled: isValid,
    );
  }
}
