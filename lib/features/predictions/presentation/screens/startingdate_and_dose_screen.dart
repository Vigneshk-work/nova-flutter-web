import 'package:flutter/material.dart';
import 'package:novo_website/features/predictions/presentation/widgets/dose_button.dart';
import 'package:novo_website/features/predictions/presentation/widgets/question_card_widget.dart';
import 'package:novo_website/features/predictions/presentation/widgets/ui_components_for_quesstions.dart';
import 'package:novo_website/features/predictions/utils/date_picker.dart';
import 'package:novo_website/features/predictions/utils/date_utilis.dart';

class StartingDateAndDoseScreen extends StatefulWidget {
  final Map<String, dynamic> answers;
  final Function(Map<String, dynamic>) onAnswersChanged;
  final Function() onNext;
  final GlobalKey<FormState> formKey;
  final bool showStartingDoes;
  final bool showStartingDate;
  final bool isEdit;
  final DateTime? maxAllowedDate;

  const StartingDateAndDoseScreen({
    super.key,
    required this.answers,
    required this.onAnswersChanged,
    required this.onNext,
    required this.formKey,
    this.showStartingDoes = true,
    this.showStartingDate = true,
    this.isEdit = false,
    this.maxAllowedDate,
  });

  @override
  State<StartingDateAndDoseScreen> createState() =>
      _StartingDateAndDoseScreenState();
}

class _StartingDateAndDoseScreenState extends State<StartingDateAndDoseScreen> {
  void _showDatePicker(BuildContext context) {
    DatePickerUtil.showCustomDatePicker(
      context: context,
      answers: widget.answers,
      maximumDate: widget.maxAllowedDate,
      onDateSelected: (DateTime picked) {
        final newAnswers = Map<String, dynamic>.from(widget.answers);
        newAnswers['startDate'] = picked.toIso8601String();
        newAnswers['startMonth'] = picked.month.toString();
        newAnswers['startYear'] = picked.year.toString();
        widget.onAnswersChanged(newAnswers);
      },
    );
  }

  List<double> get _getDoseOptions {
    final selectedMedication = widget.answers['selectedMedication'];
    if (selectedMedication == 'Ozempic') {
      return [0.25, 0.5, 1.0, 2.0];
    } else {
      // Default to Rybelsus doses
      return [3.0, 7.0, 14.0];
    }
  }

  @override
  Widget build(BuildContext context) {
    final isStartDoseValid = widget.answers['startingDose'] != null;
    final isStartDateValid = widget.answers['startDate'] != null;

    final isValid = /*isStartDoseValid &&*/
        isStartDateValid; // start dose selection removed

    // Format the selected date for display if available
    String formattedDate =
        CustomDateUtils.formatDate(widget.answers['startDate']);

    final selectedMedication =
        widget.answers['selectedMedication'] ?? 'Rybelsus';
    final doseOptions = _getDoseOptions;

    return QuestionCard(
      icon: Icons.medication_outlined,
      question: '',
      isRequired: true,
      content: Form(
        key: widget.formKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Starting Date Section
            if (widget.showStartingDate) ...[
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
                      'When did the patient start taking GLP-1 (oral/injectible)?',
                      'GLP-1',
                      false, // isRequired is handled in the text itself
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Date picker button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: InkWell(
                  onTap: () => _showDatePicker(
                    context,
                  ),
                  child: Container(
                    height: 55,
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          formattedDate,
                          style: TextStyle(
                              color: formattedDate == 'Select a date'
                                  ? Colors.grey[600]
                                  : Colors.black,
                              fontFamily: 'Apis',
                              fontSize: 16,
                              fontWeight: FontWeight.normal),
                        ),
                        Icon(
                          Icons.calendar_today,
                          color: Color(0xFF0F2B7A),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // Divider and disclaimer - styled like BloodSugarScreen
              Divider(color: Colors.grey[300]),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  'To generate a meaningful prediction, the start date is restricted to exactly one year prior to today.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontFamily: 'Apis', fontSize: 14, color: Colors.black54),
                ),
              ),

              // Add validation message if maxAllowedDate is provided
              if (widget.maxAllowedDate != null) ...[
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text(
                    'Note: Start date must be before current dose start date (${CustomDateUtils.formatDate(widget.maxAllowedDate.toString())})',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.orange[700],
                      fontFamily: 'Apis',
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],

              const SizedBox(height: 20),
            ],

            // Starting Dose Section
            if (widget.showStartingDoes) ...[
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
                      "What was the patient's starting dose (mg)?*",
                      'starting dose',
                      false, // isRequired is handled in the text itself
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              Divider(color: Colors.grey[300]),
              const SizedBox(height: 20),
              Center(
                  child: Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: doseOptions.map((dose) {
                  return DoseButton(
                    dose: selectedMedication == 'Ozempic' ? dose : dose.toInt(),
                    isSelected: widget.answers['startingDose'] == dose,
                    onSelected: (selected) {
                      widget.onAnswersChanged({'startingDose': dose});
                    },
                  );
                }).toList(),
              ))
            ]
          ],
        ),
      ),
      buttonText: widget.isEdit ? 'Save' : 'Next',
      onButtonPressed: widget.onNext,
      isButtonEnabled: isValid,
    );
  }
}
