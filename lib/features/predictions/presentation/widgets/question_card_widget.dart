import 'package:flutter/material.dart';
import 'package:novo_website/features/predictions/presentation/widgets/ui_components_for_quesstions.dart';

class QuestionCard extends StatelessWidget {
  final String question;
  final String questionHighlight;
  final Widget content;
  final String buttonText;
  final VoidCallback onButtonPressed;
  final IconData? icon;
  final bool isRequired;
  final bool isButtonEnabled;

  const QuestionCard({
    Key? key,
    this.question = '',
    this.questionHighlight = '',
    required this.content,
    required this.buttonText,
    required this.onButtonPressed,
    this.icon,
    this.isRequired = false,
    this.isButtonEnabled = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Scrollable content area
        Expanded(
          child: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null)
                    Icon(
                      icon,
                      size: 60,
                      color: const Color(0xFF0F2B7A),
                    ),
                  if (icon != null) const SizedBox(height: 20),
                  if (question.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          style: TextStyle(
                            fontFamily: 'Apis',
                            fontSize: 18,
                            color: Colors.black,
                          ),
                          children: UIComponents.buildHighlightedText(
                              question, questionHighlight, isRequired),
                        ),
                      ),
                    ),
                  const SizedBox(height: 40),
                  // Content section
                  content,
                  // Add some bottom padding to ensure content doesn't get hidden behind button
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ),
        // Fixed button at bottom that moves up with keyboard
        if (buttonText.isNotEmpty)
          Container(
            padding: EdgeInsets.only(
              left: 20,
              right: 20,
              top: 10,
              bottom: MediaQuery.of(context).viewInsets.bottom + 20,
            ),
            child: SafeArea(
              child: SizedBox(
                width: 200,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    disabledBackgroundColor: const Color(0xffDDE0E5),
                    backgroundColor: Color(0xFF0F2B7A),
                    foregroundColor:
                        isButtonEnabled ? Colors.white : Colors.grey[300],
                    padding: const EdgeInsets.symmetric(
                        vertical: 12, horizontal: 24),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  onPressed: isButtonEnabled ? onButtonPressed : null,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text(
                        buttonText,

                        style: TextStyle(fontFamily: 'Apis',color: Colors.white),
                      ),
                      const Icon(
                        Icons.arrow_forward,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
