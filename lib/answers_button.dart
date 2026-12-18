import 'package:flutter/material.dart';

/// AnswersButton is a custom widget that represents a button for an answer option in the quiz.
class AnswersButton extends StatelessWidget {
  const AnswersButton({
    super.key,
    required this.answerText,
    required this.onTap,
  });

  final String answerText;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    // The button is wrapped in a Padding widget to provide spacing around it.
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: 40,
            vertical: 20,
          ),
        ),

        child: Text(answerText),
      ),
    );
  }
}
