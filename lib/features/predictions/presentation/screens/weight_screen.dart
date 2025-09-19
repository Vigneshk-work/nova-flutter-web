import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:novo_website/features/predictions/presentation/widgets/question_card_widget.dart';

class QuestionWeightScreen extends StatefulWidget {
  final Map<String, dynamic> answers;
  final Function(Map<String, dynamic>) onAnswerChanged;
  final VoidCallback onNext;
  final GlobalKey<FormState> formKey;
  final FocusNode startWeightFocusNode;
  final bool isEdit;

  const QuestionWeightScreen({
    Key? key,
    required this.answers,
    required this.onAnswerChanged,
    required this.onNext,
    required this.formKey,
    required this.startWeightFocusNode,
    this.isEdit = false,
  }) : super(key: key);

  @override
  State<QuestionWeightScreen> createState() => _QuestionWeightScreenState();
}

class _QuestionWeightScreenState extends State<QuestionWeightScreen> {
  bool get isValid =>
      widget.answers['startWeight'] != null &&
      widget.answers['startWeight'].toString().trim().isNotEmpty;

  @override
  Widget build(BuildContext context) {
    return QuestionCard(
      icon: Icons.monitor_weight_outlined,
      question:
          'What was the patient’s weight when starting the GLP-1 treatment?',
      questionHighlight: 'weight',
      isRequired: true,
      content: Form(
        key: widget.formKey,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32.0),
              child: Center(
                child: IntrinsicWidth(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 150, // Fixed width for the text field
                        child: TextFormField(
                          focusNode: widget.startWeightFocusNode,
                          style: TextStyle(
                              color: Colors.black, fontFamily: 'Apis'),
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            hintText: '80',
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
                            if (value == null || value.isEmpty) {
                              return 'Please enter a value';
                            }
                            final double? parsedValue = double.tryParse(value);
                            if (parsedValue == null) {
                              return 'Invalid number';
                            }
                            if (parsedValue < 40.0 || parsedValue > 500.0) {
                              return 'Weight must be between 40 to 500';
                            }
                            return null;
                          },
                          onChanged: (value) {
                            widget.onAnswerChanged(
                                {'startWeight': double.tryParse(value)});
                          },
                          initialValue: widget.answers['startWeight'] != null
                              ? widget.answers['startWeight'].toString()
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
                        child: Text('kg',
                            style: TextStyle(
                                fontFamily: 'Apis',
                                fontSize: 18,
                                color: Colors.black)),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 50),
            // Divider(color: Colors.grey[300]),
            // Padding(
            //   padding: const EdgeInsets.all(16.0),
            //   child: Text(
            //     'We will remind you to do a weekly check-in where you enter your latest weight.',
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
