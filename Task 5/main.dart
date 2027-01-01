import 'package:flutter/material.dart';

import 'quiz_controller.dart';
import 'quiz_screen.dart';
import 'results_screen.dart';
import 'theme.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quiz App',
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      home: const QuizFlow(),
    );
  }
}

/// Chooses which screen to show from the current quiz stage.
class QuizFlow extends StatefulWidget {
  const QuizFlow({super.key});

  @override
  State<QuizFlow> createState() => _QuizFlowState();
}

class _QuizFlowState extends State<QuizFlow> {
  final QuizController quiz = QuizController();

  @override
  void dispose() {
    quiz.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: backgroundGradient),
      child: Scaffold(
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: ListenableBuilder(
                listenable: quiz,
                builder: (context, _) => AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: quiz.stage == QuizStage.finished
                      ? ResultsScreen(quiz: quiz)
                      : QuizScreen(key: ValueKey(quiz.index), quiz: quiz),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
