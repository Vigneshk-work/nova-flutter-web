import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:novo_website/features/predictions/presentation/widgets/question_card_widget.dart';

class DiagnosisDateScreen extends StatefulWidget {
  final Map<String, dynamic> answers;
  final Function(Map<String, dynamic>) onAnswersChanged;
  final Function() onNext;
  final GlobalKey<FormState> formKey;
  final bool isEdit;

  const DiagnosisDateScreen(
      {super.key,
      required this.answers,
      required this.onAnswersChanged,
      required this.onNext,
      required this.formKey,
      this.isEdit = false});

  @override
  State<DiagnosisDateScreen> createState() => _DiagnosisDateScreenState();
}

class _DiagnosisDateScreenState extends State<DiagnosisDateScreen> {
  @override
  Widget build(BuildContext context) {
    // List of all months
    final List<String> months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];
    final currentYear = DateTime.now().year;
    final currentMonth = DateTime.now().month;

    bool _isDateInFuture() {
      if (widget.answers['diagnosisYear'] == null ||
          widget.answers['diagnosisMonth'] == null) {
        return false;
      }

      final selectedYear =
          int.tryParse(widget.answers['diagnosisYear'].toString());
      final selectedMonth =
          int.tryParse(widget.answers['diagnosisMonth'].toString());

      if (selectedYear == null || selectedMonth == null) {
        return false;
      }

      if (selectedYear > currentYear) {
        return true;
      }

      if (selectedYear == currentYear && selectedMonth > currentMonth) {
        return true;
      }

      return false;
    }

    final isValid = widget.answers['diagnosisYear'] != null &&
        widget.answers['diagnosisYear'].toString().trim().isNotEmpty &&
        !_isDateInFuture();

    return QuestionCard(
      icon: Icons.calendar_month,
      question: 'When was the patient diagnosed with Type 2 diabetes?',
      questionHighlight: 'type 2 diabetes',
      isRequired: true,
      content: Form(
        key: widget.formKey,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text('MONTH',
                        style: TextStyle(
                            fontFamily: 'Apis',
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.black)),
                    const SizedBox(height: 8),
                    Container(
                      height: 55,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      child: DropdownButtonFormField<String>(
                        value: widget.answers['diagnosisMonth'] != null
                            ? months[int.tryParse(widget
                                        .answers['diagnosisMonth']
                                        .toString()) !=
                                    null
                                ? (int.parse(widget.answers['diagnosisMonth']
                                            .toString()) -
                                        1) %
                                    12
                                : 0]
                            : null,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 8),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.0),
                            borderSide: BorderSide.none,
                          ),
                          errorStyle: TextStyle(
                            color: Colors.red[700],
                            fontFamily: 'Apis',
                          ),
                        ),
                        dropdownColor: Colors.grey[200],
                        style:
                            TextStyle(color: Colors.black, fontFamily: 'Apis'),
                        hint: Text('Select',
                            style: TextStyle(color: Colors.grey[600])),
                        items: months.map((String month) {
                          return DropdownMenuItem<String>(
                            value: month,
                            child: Text(month),
                          );
                        }).toList(),
                        onChanged: (String? newValue) {
                          if (newValue != null) {
                            final newAnswers =
                                Map<String, dynamic>.from(widget.answers);
                            newAnswers['diagnosisMonth'] =
                                (months.indexOf(newValue) + 1).toString();
                            widget.onAnswersChanged(newAnswers);
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 24),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text('* YEAR',
                        style: TextStyle(
                            fontFamily: 'Apis',
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.black)),
                    const SizedBox(height: 8),
                    TextFormField(
                      style: TextStyle(color: Colors.black, fontFamily: 'Apis'),
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      decoration: InputDecoration(
                        hintText: '2018',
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
                          return 'Please enter a year';
                        }
                        final int? parsedValue = int.tryParse(value);
                        if (parsedValue == null) {
                          return 'Enter a valid year';
                        }
                        if (parsedValue < 1900 || parsedValue > currentYear) {
                          return 'Year must be between 1900 to $currentYear';
                        }

                        if (_isDateInFuture()) {
                          return 'Future date not allowed';
                        }

                        return null;
                      },
                      onChanged: (value) {
                        final newAnswers =
                            Map<String, dynamic>.from(widget.answers);
                        newAnswers['diagnosisYear'] = value;
                        widget.onAnswersChanged(newAnswers);
                      },
                      initialValue: widget.answers['diagnosisYear'] ?? '',
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(4),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      buttonText: widget.isEdit ? 'Save' : 'Next',
      onButtonPressed: () {
        // Validate both form fields before proceeding
        if (widget.formKey.currentState!.validate() && !_isDateInFuture()) {
          widget.onNext();
        }
      },
      isButtonEnabled: isValid,
    );
  }
}
