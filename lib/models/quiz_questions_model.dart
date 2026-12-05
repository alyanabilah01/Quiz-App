class QuizQuestionModel {
  const QuizQuestionModel(this.question, this.answers);

  final String question;
  // final does not allow for the list to be modified, but it allows you to rearrange the list.
  final List<String> answers;

  List<String> getShuffledAnswers() {
    final shuffledList = List<String>.from(answers);
    shuffledList.shuffle();
    return shuffledList;
  }
}
