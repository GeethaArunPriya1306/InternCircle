import 'package:flutter/material.dart';

import 'quiz_controller.dart';
import 'theme.dart';

class QuizScreen extends StatelessWidget {
  final QuizController quiz;

  const QuizScreen({super.key, required this.quiz});

  @override
  Widget build(BuildContext context) {
    final answered = quiz.stage == QuizStage.answered;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Question ${quiz.index + 1} of ${quiz.total}',
                style: const TextStyle(fontWeight: FontWeight.bold, color: inkColor)),
            Text('Score: ${quiz.score}',
                style: const TextStyle(fontWeight: FontWeight.bold, color: primaryColor)),
          ],
        ),
        const SizedBox(height: 10),
        LinearProgressIndicator(
          value: (quiz.index + 1) / quiz.total,
          minHeight: 10,
          borderRadius: BorderRadius.circular(10),
        ),
        const SizedBox(height: 28),
        Text(quiz.current.text,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: inkColor)),
        const SizedBox(height: 20),
        for (var i = 0; i < quiz.current.options.length; i++) _option(i, answered),
        if (answered) ...[
          const SizedBox(height: 8),
          Text(
            quiz.wasCorrect
                ? 'Correct! Well done.'
                : 'Wrong. The answer is ${quiz.current.options[quiz.current.correctIndex]}.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: quiz.wasCorrect ? correctColor : wrongColor,
            ),
          ),
        ],
        const SizedBox(height: 20),
        FilledButton(
          onPressed: answered ? quiz.next : null,
          child: Text(quiz.isLast ? 'See Results' : 'Next'),
        ),
      ],
    );
  }

  Widget _option(int i, bool answered) {
    var color = Colors.white;
    var textColor = inkColor;
    IconData icon = Icons.circle_outlined;

    if (answered && i == quiz.current.correctIndex) {
      color = correctColor;
      textColor = Colors.white;
      icon = Icons.check_circle;
    } else if (answered && i == quiz.selected) {
      color = wrongColor;
      textColor = Colors.white;
      icon = Icons.cancel;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: color,
        elevation: 2,
        borderRadius: BorderRadius.circular(16),
        child: ListTile(
          onTap: answered ? null : () => quiz.select(i),
          leading: Icon(icon, color: textColor),
          title: Text(quiz.current.options[i],
              style: TextStyle(color: textColor, fontWeight: FontWeight.w600)),
        ),
      ),
    );
  }
}
