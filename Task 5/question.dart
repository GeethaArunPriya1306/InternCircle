/// One multiple-choice question.
class Question {
  final String text;
  final List<String> options;
  final int correctIndex;

  const Question(this.text, this.options, this.correctIndex);
}
