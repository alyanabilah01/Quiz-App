import 'package:flutter/material.dart';
import 'package:quiz_app/start_interface.dart';
import 'package:quiz_app/questions_interface.dart';
import 'package:quiz_app/data/questions.dart';

class Quiz extends StatefulWidget {
  Quiz({super.key});

  @override
  State<StatefulWidget> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz> {
  List<String> selectedAnswers = [];
  var activeScreen = 'start-screen';

  void switchScreen() {
    setState(() {
      // reload the widget tree and update the UI
      activeScreen = 'questions-screen';
    });
  }

  // Function to handle the answer selection and move to the next question
  void chooseAnswer(String answer) {
    selectedAnswers.add(answer);

    if (selectedAnswers.length == questions.length) {
      setState(() {
        selectedAnswers = [];
        activeScreen = 'start-screen';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget currentScreen = StartInterface(switchScreen);

    if (activeScreen == 'questions-screen') {
      currentScreen = QuestionsInterface(onSelectAnswer: chooseAnswer);
    }

    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color.fromARGB(255, 84, 9, 9),
                const Color.fromARGB(255, 162, 101, 101),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),

          child: currentScreen,
        ),
      ),
    );
  }
}
