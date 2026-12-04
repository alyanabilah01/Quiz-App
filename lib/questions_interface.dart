import 'package:flutter/material.dart';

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
    return Center(
      child: Text('Questions Interface'),
    );
  }
}
