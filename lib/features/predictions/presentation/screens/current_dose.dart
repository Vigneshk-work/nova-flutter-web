import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:novo_website/features/predictions/presentation/widgets/dose_button.dart';
import 'package:novo_website/features/predictions/presentation/widgets/question_card_widget.dart';
import 'package:novo_website/features/predictions/presentation/widgets/ui_components_for_quesstions.dart';
import 'package:novo_website/features/predictions/utils/date_utilis.dart';

class CurrentDoseScreen extends StatefulWidget {
  final Map<String, dynamic> answers;
  final Function(Map<String, dynamic>) onAnswerChanged;
  final VoidCallback onNext;
  final GlobalKey<FormState> formKey;
  final FocusNode doseDurationFocusNode;
  final bool showCurrentDose;
  final bool showCurrentDoseWeek;
  final bool isEditMode;

  const CurrentDoseScreen(
      {Key? key,
      required this.answers,
      required this.onAnswerChanged,
      required this.onNext,
      required this.formKey,
      required this.doseDurationFocusNode,
      this.showCurrentDose = true,
      this.showCurrentDoseWeek = true,
      this.isEditMode = false})
      : super(key: key);

  @override
  State<CurrentDoseScreen> createState() => _CurrentDoseScreenState();
}

class _CurrentDoseScreenState extends State<CurrentDoseScreen> {
  bool _hasShownNoReminderDialog = false; // Track if we've shown the dialog

  @override
  void initState() {
    super.initState();

    if (widget.answers['currentDoseStartDate'] != null &&
        widget.answers['doseDuration'] == null) {
      final startDate = widget.answers['currentDoseStartDate'] as DateTime;
      final weeks = CustomDateUtils.calculateWeeksBetween(startDate);

      // Update the answers with the calculated weeks
      widget.onAnswerChanged({'doseDuration': weeks});
    }
  }

  bool get isValid =>
      widget.answers['currentDose'] != null &&
      widget.answers['doseDuration'] != null &&
      widget.answers['doseDuration'].toString().trim().isNotEmpty;

  // Get dose options based on selected medication
  List<double> get _getDoseOptions {
    final selectedMedication = widget.answers['selectedMedication'];
    if (selectedMedication == 'Ozempic') {
      return [0.25, 0.5, 1.0, 2.0];
    } else {
      // Default to Rybelsus doses
      return [3.0, 7.0, 14.0];
    }
  }

  // Get dose display text
  String _getDoseDisplayText(double dose) {
    final selectedMedication = widget.answers['selectedMedication'];
    if (selectedMedication == 'Ozempic') {
      return dose.toString();
    } else {
      return dose.toInt().toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    // Calculate max allowed weeks since starting medication
    int? maxWeeks = CustomDateUtils.calculateMaxWeeks(
      widget.answers['startDate'].toString(),
    );

    final selectedMedication =
        widget.answers['selectedMedication'] ?? 'Rybelsus';
    final doseOptions = _getDoseOptions;

    return QuestionCard(
      icon: Icons.biotech_outlined,
      question: '',
      isRequired: true,
      content: Form(
        key: widget.formKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Current Dose Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: TextStyle(
                    fontFamily: 'Apis',
                    fontSize: 18,
                    color: Colors.black,
                    fontWeight: FontWeight.normal,
                  ),
                  children: UIComponents.buildHighlightedText(
                    "What is the patient's current dose (mg)?*",
                    'current dose',
                    false, // isRequired is handled in the text itself
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Dose selection buttons - Dynamic based on medication
            Center(
              child: Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: doseOptions.map((dose) {
                  return DoseButton(
                    dose: selectedMedication == 'Ozempic' ? dose : dose.toInt(),
                    isSelected: widget.answers['currentDose'] == dose,
                    onSelected: (selected) {
                      widget.onAnswerChanged({'currentDose': dose});
                    },
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 30),
            Divider(color: Colors.grey[300]),
            const SizedBox(height: 20),

            // Dose Duration Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: TextStyle(
                    fontFamily: 'Apis',
                    fontSize: 18,
                    color: Colors.black,
                    fontWeight: FontWeight.normal,
                  ),
                  children: UIComponents.buildHighlightedText(
                    'How long has the patient been on this current dose${widget.answers['currentDose'] != null ? ' (${_getDoseDisplayText(widget.answers['currentDose'])} mg)?*' : '?*'}',
                    'current dose',
                    false, // isRequired is handled in the text itself
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Dose duration input - CENTERED with IntrinsicWidth approach
            Center(
              child: IntrinsicWidth(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 150, // Fixed width for the input field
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

                          if (parsedValue < 0) {
                            return 'Must be at least 0';
                          }

                          if (maxWeeks != null && parsedValue > maxWeeks) {
                            return 'Cannot exceed $maxWeeks weeks (time since starting ${selectedMedication})';
                          }

                          // Original max check
                          if (parsedValue > 52) {
                            return 'Cannot exceed 52 weeks';
                          }

                          return null;
                        },
                        onChanged: (value) {
                          final weeks = int.tryParse(value);
                          if (weeks != null) {
                            widget.onAnswerChanged({'doseDuration': weeks});
                            // Calculate start date when weeks change
                          }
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
                    Padding(
                      padding: const EdgeInsets.only(top: 15),
                      child: Text('WEEKS',
                          style: TextStyle(
                              fontFamily: 'Apis',
                              fontSize: 16,
                              color: Colors.black)),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),
            // Divider(color: Colors.grey[300]),
            // Padding(
            //   padding: const EdgeInsets.all(16.0),
            //   child: Text(
            //     'As part of the weekly check-ins we will ask you if have taken your weekly dose.',
            //     textAlign: TextAlign.center,
            //     style: TextStyle(
            //         fontFamily: 'Apis', fontSize: 14, color: Colors.black54),
            //   ),
            // ),
          ],
        ),
      ),
      buttonText: 'Next',
      onButtonPressed: widget.onNext,
      isButtonEnabled: isValid,
    );
  }
}
