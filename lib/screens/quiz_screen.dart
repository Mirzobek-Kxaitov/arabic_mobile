import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/quiz_provider.dart';
import 'result_screen.dart';

class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A1931),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A1931),
        foregroundColor: const Color(0xFFFFD700),
        title: Consumer<QuizProvider>(
          builder: (context, quizProvider, child) {
            return Text(
              '${quizProvider.selectedTopic} Quiz',
              style: const TextStyle(fontWeight: FontWeight.bold),
            );
          },
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Consumer<QuizProvider>(
        builder: (context, quizProvider, child) {
          if (quizProvider.questions.isEmpty) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (quizProvider.quizCompleted) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ResultScreen()),
              );
            });
            return const SizedBox();
          }

          final question = quizProvider.currentQuestion!;
          final progress = (quizProvider.currentQuestionIndex + 1) / quizProvider.totalQuestions;

          return Container(
            decoration: const BoxDecoration(
              color: Color(0xFF0A1931),
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    LinearProgressIndicator(
                      value: progress,
                      backgroundColor: const Color(0xFF1A2332),
                      valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFFFD700)),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Question ${quizProvider.currentQuestionIndex + 1} of ${quizProvider.totalQuestions}',
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.white70,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 30),
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1A2332),
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          color: const Color(0xFFFFD700),
                          width: 1,
                        ),
                      ),
                      child: Text(
                        question.questionText,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          height: 1.5,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 30),
                    Expanded(
                      child: ListView.builder(
                        itemCount: question.options.length,
                        itemBuilder: (context, index) {
                          return _buildOptionCard(
                            context,
                            question.options[index],
                            index,
                            quizProvider,
                          );
                        },
                      ),
                    ),
                    if (quizProvider.answerSubmitted)
                      Padding(
                        padding: const EdgeInsets.only(top: 20),
                        child: ElevatedButton(
                          onPressed: () {
                            quizProvider.nextQuestion();
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFE65100),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: Text(
                            quizProvider.currentQuestionIndex == quizProvider.totalQuestions - 1
                                ? 'View Results'
                                : 'Next Question',
                            style: const TextStyle(fontSize: 16),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildOptionCard(
    BuildContext context,
    String option,
    int index,
    QuizProvider quizProvider,
  ) {
    Color? backgroundColor;
    Color? borderColor;
    IconData? icon;

    if (quizProvider.answerSubmitted) {
      if (index == quizProvider.currentQuestion!.correctAnswerIndex) {
        backgroundColor = const Color(0xFF1B4332);
        borderColor = Colors.green;
        icon = Icons.check_circle;
      } else if (index == quizProvider.selectedAnswerIndex) {
        backgroundColor = const Color(0xFF4A1A1A);
        borderColor = Colors.red;
        icon = Icons.cancel;
      }
    } else if (index == quizProvider.selectedAnswerIndex) {
      backgroundColor = const Color(0xFF2A3441);
      borderColor = const Color(0xFFFFD700);
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: quizProvider.answerSubmitted
            ? null
            : () {
                quizProvider.selectAnswer(index);
                Future.delayed(const Duration(milliseconds: 300), () {
                  quizProvider.submitAnswer();
                });
              },
        child: Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: backgroundColor ?? const Color(0xFF1A2332),
            border: Border.all(
              color: borderColor ?? const Color(0xFF3A4A5C),
              width: 2,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: borderColor != null ? const Color(0xFF0A1931) : const Color(0xFF2A3441),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Center(
                  child: icon != null
                      ? Icon(icon, color: borderColor, size: 20)
                      : Text(
                          String.fromCharCode(65 + index),
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: borderColor ?? Colors.white70,
                          ),
                        ),
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Text(
                  option,
                  style: TextStyle(
                    fontSize: 16,
                    color: borderColor ?? Colors.white,
                    fontWeight: borderColor != null ? FontWeight.w500 : FontWeight.normal,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}