import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:novo_website/features/predictions/presentation/widgets/question_card_widget.dart';

class YearOfBirthScreen extends StatefulWidget {
  final Map<String, dynamic> answers;
  final Function(Map<String, dynamic>) onAnswersChanged;
  final Function() onNext;
  final GlobalKey<FormState> formKey;
  final FocusNode yearOfBirthFocusNode;

  const YearOfBirthScreen({
    super.key,
    required this.answers,
    required this.onAnswersChanged,
    required this.onNext,
    required this.formKey,
    required this.yearOfBirthFocusNode,
  });

  @override
  State<YearOfBirthScreen> createState() => _YearOfBirthScreenState();
}

class _YearOfBirthScreenState extends State<YearOfBirthScreen> {
  @override
  Widget build(BuildContext context) {
    // final isValid = widget.answers['yearOfBirth'] != null &&
    //     widget.answers['yearOfBirth'].toString().trim().isNotEmpty;
    final currentYear = DateTime.now().year;

    return QuestionCard(
      icon: Icons.monitor_weight_outlined,
      question: 'What is your year of Birth?',
      questionHighlight: 'Year of Birth',
      isRequired: true,
      content: Form(
        key: widget.formKey,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 3,
                    child: TextFormField(
                      focusNode: widget.yearOfBirthFocusNode,
                      style: TextStyle(color: Colors.black, fontFamily: 'Apis'),
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        hintText: '1999',
                        hintStyle: TextStyle(color: Colors.grey[600]),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.0),
                          borderSide: BorderSide.none,
                        ),
                        filled: true,
                        fillColor: Colors.grey[200],
                        errorStyle: TextStyle(
                          color: Colors.red[700],
                          fontFamily: 'Apis',
                          fontSize: 12,
                          height: 1.2,
                        ),
                        errorMaxLines: 3,
                        contentPadding: EdgeInsets.fromLTRB(12, 12, 12, 16),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return null;
                        }
                        final int? parsedValue = int.tryParse(value);
                        if (parsedValue == null) {
                          return 'Enter a valid year';
                        }
                        if (parsedValue < 1900 || parsedValue > currentYear) {
                          return 'Year must be between 1900 to $currentYear';
                        }
                        return null;
                      },
                      onChanged: (value) {
                        final newAnswers =
                            Map<String, dynamic>.from(widget.answers);
                        newAnswers['yearOfBirth'] = int.tryParse(value);
                        widget.onAnswersChanged(newAnswers);
                      },
                      initialValue: widget.answers['yearOfBirth'] != null
                          ? widget.answers['yearOfBirth'].toString()
                          : '',
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                ],
              ),
            ),
          ],
        ),
      ),
      buttonText: 'Next',
      onButtonPressed: widget.onNext,
      isButtonEnabled: true,
    );
  }
}
