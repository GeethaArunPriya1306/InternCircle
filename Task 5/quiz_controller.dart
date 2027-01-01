import 'package:flutter/foundation.dart';

import 'question.dart';
import 'questions.dart';

/// State machine:
/// answering --select--> answered --next--> answering (more questions)
///                                      \-> finished  (last question)
/// finished --restart--> answering
enum QuizStage { answering, answered, finished }

class QuizController extends ChangeNotifier {
  QuizStage stage = QuizStage.answering;
  int index = 0;
  int score = 0;
  int? selected;

  int get total => questions.length;
  Question get current => questions[index];
  bool get isLast => index == total - 1;
  bool get wasCorrect => selected == current.correctIndex;

  void select(int option) {
    if (stage != QuizStage.answering) return; // one answer per question
    selected = option;
    if (wasCorrect) score++;
    stage = QuizStage.answered;
    notifyListeners();
  }

  void next() {
    if (stage != QuizStage.answered) return;
    if (isLast) {
      stage = QuizStage.finished;
    } else {
      index++;
      selected = null;
      stage = QuizStage.answering;
    }
    notifyListeners();
  }

  void restart() {
    index = 0;
    score = 0;
    selected = null;
    stage = QuizStage.answering;
    notifyListeners();
  }
}
