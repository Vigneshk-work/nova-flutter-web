import 'package:flutter/material.dart';
import 'package:novo_website/features/predictions/presentation/widgets/question_card_widget.dart';

class CompletionScreen extends StatelessWidget {
  final Function() onNext;

  const CompletionScreen({
    super.key,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return QuestionCard(
      content: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.check,
            size: 80,
            color: const Color(0xFF0F2B7A),
          ),
          const SizedBox(height: 30),
          Text(
            'Thank you!',
            style: TextStyle(
              fontFamily: 'Apis',
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF0F2B7A),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'You have now provided the information needed to show you a prediction.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Apis',
              fontSize: 16,
              color: Colors.black,
            ),
          ),
        ],
      ),
      buttonText: 'See Predictions',
      onButtonPressed: onNext,
      isButtonEnabled: true,
    );
  }
}
