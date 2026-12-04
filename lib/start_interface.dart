import 'package:flutter/material.dart';

class StartInterface extends StatelessWidget {
  // Constructor for the StartInterface class
  StartInterface(this.startQuiz, {super.key});

  final void Function() startQuiz;

  // Build function to create the UI of the StartInterface
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            'assets/quiz-logo.png',
            width: 300,
          ),

          //Space between image and text
          const SizedBox(height: 20),

          const Text(
            "Flutter Quiz App",
            style: TextStyle(
              color: Color.fromARGB(255, 0, 0, 0),
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          // Space between text and button
          const SizedBox(height: 20),

          // Button to start the quiz
          OutlinedButton.icon(
            onPressed: () {
              startQuiz(); // Call the startQuiz function when the button is pressed
            },
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color.fromARGB(255, 255, 255, 255),
              side: const BorderSide(
                width: 2,
                color: Colors.white,
              ),
            ), //Set the border color and width
            //Label and icon for the button
            label: const Text(
              "Start Quiz",
              style: TextStyle(
                color: Color.fromARGB(255, 255, 255, 255),
              ),
            ),
            icon: const Icon(
              Icons.arrow_forward,
              color: Color.fromARGB(255, 255, 255, 255),
            ),
          ),
        ],
      ),
    );
  }
}
