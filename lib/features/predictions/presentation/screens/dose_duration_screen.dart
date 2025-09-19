import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:novo_website/features/predictions/presentation/widgets/question_card_widget.dart';
import 'package:novo_website/features/predictions/utils/date_utilis.dart';

class DoseDurationScreen extends StatefulWidget {
  final Map<String, dynamic> answers;
  final Function(Map<String, dynamic>) onAnswerChanged;
  final VoidCallback onNext;
  final GlobalKey<FormState> formKey;
  final FocusNode doseDurationFocusNode;

  const DoseDurationScreen({
    Key? key,
    required this.answers,
    required this.onAnswerChanged,
    required this.onNext,
    required this.formKey,
    required this.doseDurationFocusNode,
  }) : super(key: key);

  @override
  State<DoseDurationScreen> createState() => _DoseDurationScreenState();
}

class _DoseDurationScreenState extends State<DoseDurationScreen> {
  bool get isValid =>
      widget.answers['doseDuration'] != null &&
      widget.answers['doseDuration'].toString().trim().isNotEmpty;

  @override
  Widget build(BuildContext context) {
    // Calculate max allowed weeks since starting Rybelsus
    int? maxWeeks = CustomDateUtils.calculateMaxWeeks(
      widget.answers['startDate'].toString(),
    );

    return QuestionCard(
      icon: Icons.medication_liquid_outlined,
      question:
          'How long have you been on your current dose (${widget.answers['currentDose']} mg)?',
      questionHighlight: '${widget.answers['currentDose']} mg',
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
                      focusNode: widget.doseDurationFocusNode,
                      style: const TextStyle(
                          color: Colors.black, fontFamily: 'Apis'),
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        hintText: '4',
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
                        contentPadding:
                            const EdgeInsets.fromLTRB(12, 12, 12, 16),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter a value';
                        }

                        final int? parsedValue = int.tryParse(value);
                        if (parsedValue == null) {
                          return 'Invalid number';
                        }

                        if (parsedValue < 1) {
                          return 'Must be at least 1';
                        }

                        if (maxWeeks != null && parsedValue > maxWeeks) {
                          return 'Cannot exceed $maxWeeks weeks (time since starting ${widget.answers['selectedMedication']} )';
                        }

                        // Original max check
                        if (parsedValue > 52) {
                          return 'Cannot exceed 52 weeks';
                        }

                        return null;
                      },
                      onChanged: (value) {
                        widget.onAnswerChanged(
                            {'doseDuration': int.tryParse(value)});
                      },
                      initialValue: widget.answers['doseDuration'] != null
                          ? widget.answers['doseDuration'].toString()
                          : '',
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    flex: 2,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 15),
                      child: Text('WEEKS',
                          style: TextStyle(
                              fontFamily: 'Apis',
                              fontSize: 16,
                              color: Colors.black)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 50),
            Divider(color: Colors.grey[300]),
          ],
        ),
      ),
      buttonText: 'Next',
      onButtonPressed: widget.onNext,
      isButtonEnabled: isValid,
    );
  }
}
