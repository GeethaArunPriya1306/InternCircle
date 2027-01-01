import 'package:flutter/material.dart';

import 'quiz_controller.dart';
import 'theme.dart';

class ResultsScreen extends StatelessWidget {
  final QuizController quiz;

  const ResultsScreen({super.key, required this.quiz});

  String get message {
    final ratio = quiz.score / quiz.total;
    if (ratio >= 0.8) return 'Excellent work!';
    if (ratio >= 0.5) return 'Good job, keep going!';
    return 'Keep practising!';
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const Icon(Icons.emoji_events, size: 96, color: Color(0xFFF2A900)),
          const SizedBox(height: 12),
          Text(message,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: inkColor)),
          const SizedBox(height: 16),
          Text('${quiz.score} / ${quiz.total}',
              style: const TextStyle(fontSize: 56, fontWeight: FontWeight.w900, color: primaryColor)),
          Text('Correct: ${quiz.score}   Wrong: ${quiz.total - quiz.score}',
              style: const TextStyle(fontSize: 16, color: inkColor)),
          const SizedBox(height: 32),
          FilledButton.icon(
            onPressed: quiz.restart,
            icon: const Icon(Icons.refresh),
            label: const Text('Restart Quiz'),
          ),
        ],
      ),
    );
  }
}
