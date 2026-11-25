import 'package:flutter/material.dart';

class Quiz extends StatelessWidget {
   Quiz({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color.fromARGB(255, 36, 9, 84),
                const Color.fromARGB(255, 95, 115, 188),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),

          child: Center(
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

                //Space between text and button
                const SizedBox(height: 20),

                //Outlined button with icon
                OutlinedButton.icon(
                  onPressed: () {},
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
                      fontSize: 18,
                    ),
                  ),
                  icon: const Icon(Icons.arrow_right_alt),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
