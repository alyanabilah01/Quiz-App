import 'package:flutter/material.dart';
import 'package:quiz_app/answers_button.dart';
import 'package:google_fonts/google_fonts.dart';

class QuestionsInterface extends StatefulWidget {
  const QuestionsInterface({super.key});

  @override
  State<QuestionsInterface> createState() {
    return _QuestionsInterfaceState();
  }
}

class _QuestionsInterfaceState extends State<QuestionsInterface> {
  @override
  Widget build(BuildContext context) {
    final currentQuestion = "Insert a question here";

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            currentQuestion,
            style: GoogleFonts.lato(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          AnswersButton(
            answerText: 'Answer 1',
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
