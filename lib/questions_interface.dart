import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:quiz_app/answers_button.dart';
import 'package:google_fonts/google_fonts.dart';

/// QuestionsInterface is a stateful widget that represents the interface for displaying quiz questions and answer options.
class QuestionsInterface extends StatefulWidget {
  const QuestionsInterface({super.key, required this.onSelectAnswer});

  // Variable to keep track of the current question user is on
  @override
  State<QuestionsInterface> createState() {
    return _QuestionsInterfaceState();
  }

  // Callback function to handle the answer selection and move to the next question
  final void Function(String answer) onSelectAnswer;
}

class _QuestionsInterfaceState extends State<QuestionsInterface> {
  // Variable to keep track of the current question user is on
  var currentQuestionIndex = 0;

  // Function to handle the answer selection and move to the next question
  // Increase the currentQuestionIndex by 1 to move to the next question
  void answerQuestion(String selectedAnswer) {
    // Call the onSelectAnswer callback function with the selected answer
    widget.onSelectAnswer(selectedAnswer);
    setState(() {
      // reload the widget tree and update the UI
      currentQuestionIndex++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Keeps track of the current question being shown based on the currentQuestionIndex
    final currentQuestion = questions[currentQuestionIndex];

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            currentQuestion.question,
            style: GoogleFonts.lato(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          // Generate a list of AnswersButton widgets for each answer option of the current question
          // map() is used to map each answer option into an AnswersButton widget
          ...currentQuestion.getShuffledAnswers().map((answer) {
            return AnswersButton(
              answerText: answer,
              onTap: () {
                answerQuestion(
                  answer,
                ); // Call the answerQuestion function when an answer button is tapped
              },
            );
          }),
        ],
      ),
    );
  }
}
