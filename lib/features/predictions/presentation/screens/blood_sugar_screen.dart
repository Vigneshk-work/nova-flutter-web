import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:novo_website/features/predictions/presentation/widgets/question_card_widget.dart';

class BloodSugarScreen extends StatefulWidget {
  final Map<String, dynamic> answers;
  final Function(Map<String, dynamic>) onAnswersChanged;
  final Function() onNext;
  final GlobalKey<FormState> formKey;
  final FocusNode a1cFocusNode;
  final bool isEdit;

  const BloodSugarScreen(
      {super.key,
      required this.answers,
      required this.onAnswersChanged,
      required this.onNext,
      required this.formKey,
      required this.a1cFocusNode,
      this.isEdit = false});

  @override
  State<BloodSugarScreen> createState() => _BloodSugarScreenState();
}

class _BloodSugarScreenState extends State<BloodSugarScreen> {
  @override
  Widget build(BuildContext context) {
    final isValid = widget.answers['HbA1c'] != null;

    return QuestionCard(
      icon: Icons.water_drop_outlined,
      question:
          'What was the patient’s blood sugar (HbA1c level) when he/she started the GLP-1 treatment?',
      questionHighlight: 'HbA1c',
      isRequired: true,
      content: Form(
        key: widget.formKey,
        child: Column(
          children: [
            Center(
              child: IntrinsicWidth(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 150, // Fixed width for the input field
                      child: TextFormField(
                        focusNode: widget.a1cFocusNode,
                        style:
                            TextStyle(color: Colors.black, fontFamily: 'Apis'),
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          hintText: '8.5',
                          hintStyle: TextStyle(
                              color: Colors.grey.shade500,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Apis'),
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
                          if (value == null || value.isEmpty) {
                            return 'Please enter a value';
                          }
                          final double? parsedValue = double.tryParse(value);
                          if (parsedValue == null) {
                            return 'Enter a valid number';
                          }
                          if (parsedValue < 3.0 || parsedValue > 15.0) {
                            return 'Value must be between 3 to 15';
                          }
                          return null;
                        },
                        onChanged: (value) {
                          final newAnswers =
                              Map<String, dynamic>.from(widget.answers);
                          newAnswers['HbA1c'] = double.tryParse(value);
                          widget.onAnswersChanged(newAnswers);
                        },
                        initialValue: widget.answers['HbA1c'] != null
                            ? widget.answers['HbA1c'].toString()
                            : '',
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                              RegExp(r'^\d*\.?\d*$')),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    Padding(
                      padding: const EdgeInsets.only(top: 15),
                      child: Text(
                        '%',
                        style: TextStyle(
                            fontFamily: 'Apis',
                            fontSize: 18,
                            color: Colors.black),
                      ),
                    ),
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
      ),
      buttonText: widget.isEdit ? 'Save' : 'Next',
      onButtonPressed: widget.onNext,
      isButtonEnabled: isValid,
    );
  }
}
