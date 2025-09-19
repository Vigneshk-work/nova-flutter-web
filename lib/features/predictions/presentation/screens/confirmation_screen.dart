import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:novo_website/features/predictions/presentation/screens/prediction_screen.dart';
import 'package:novo_website/features/predictions/utils/date_utilis.dart';

import 'package:shared_preferences/shared_preferences.dart';

class ConfirmationScreen extends StatelessWidget {
  final Map<String, dynamic> answers;
  final bool dontShowAgain;
  final Function(bool) onDontShowAgainChanged;

  const ConfirmationScreen({
    Key? key,
    required this.answers,
    required this.dontShowAgain,
    required this.onDontShowAgainChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Product purpose section
                      Text(
                        'Product purpose',
                        style: TextStyle(
                          fontFamily: 'Apis',
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0F2B7A),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "The solution is designed to provide predictions on expected changes in weight, HbA1c, and CVD risk based on participants data from Novo Nordisk's clinical trials, for individual T2D (Type 2 Diabetes) patients treated with Novo Nordisk medicines.",
                        style: TextStyle(
                          fontFamily: 'Apis',
                          fontSize: 14,
                          color: Colors.black87,
                        ),
                      ),

                      const SizedBox(height: 22),

                      // Prediction of impact section
                      Text(
                        'Prediction of impact',
                        style: TextStyle(
                          fontFamily: 'Apis',
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF0F2B7A),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'By combing your personal data with NN clinical trial data, the solution predict outcomes to help set realistic expectations for your treatment journey.',
                        style: TextStyle(
                          fontFamily: 'Apis',
                          fontSize: 14,
                          color: Colors.black87,
                        ),
                      ),

                      const SizedBox(height: 22),

                      // No replacement section
                      Text(
                        'No replacement',
                        style: TextStyle(
                          fontFamily: 'Apis',
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF0F2B7A),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'The predictions provided are intended to support your treatment plan, not replace professional medical advice. Always consult your healthcare provider for personalized medical advice and treatment plans.',
                        style: TextStyle(
                          fontFamily: 'Apis',
                          fontSize: 14,
                          color: Colors.black87,
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Don't show again checkbox
                      Row(
                        children: [
                          Checkbox(
                            value: dontShowAgain,
                            onChanged: (value) {
                              onDontShowAgainChanged(value ?? false);
                            },
                            activeColor: const Color(0xFF0F2B7A),
                          ),
                          Text(
                            "Don't show this again",
                            style: TextStyle(
                              fontFamily: 'Apis',
                              fontSize: 12,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 16.0),
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () async {
                      final currentDoseStartDate =
                          CustomDateUtils.calculateStartDate(
                              /*answers['doseDuration']*/
                              0);
                      answers['currentDoseStartDate'] = currentDoseStartDate;
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PredictionScreen(
                            answers: answers,
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0F2B7A),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                    child: const Text(
                      'Confirm',
                      style: TextStyle(
                        fontFamily: 'Apis',
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
