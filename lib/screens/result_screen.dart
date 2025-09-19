import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/quiz_provider.dart';
import 'home_screen.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A1931),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A1931),
        foregroundColor: const Color(0xFFFFD700),
        title: const Text(
          'Quiz Results',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: Consumer<QuizProvider>(
        builder: (context, quizProvider, child) {
          final percentage = quizProvider.scorePercentage;
          final isGoodScore = percentage >= 70;

          return Container(
            decoration: const BoxDecoration(
              color: Color(0xFF0A1931),
            ),
            child: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(30),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1A2332),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: const Color(0xFFFFD700),
                          width: 2,
                        ),
                      ),
                      child: Column(
                        children: [
                          Icon(
                            isGoodScore ? Icons.celebration : Icons.sentiment_neutral,
                            size: 80,
                            color: isGoodScore ? Colors.green : Colors.orange,
                          ),
                          const SizedBox(height: 20),
                          Text(
                            isGoodScore ? 'Excellent!' : 'Good Try!',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: isGoodScore ? Colors.green : Colors.orange,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            isGoodScore
                                ? 'Great job on your Arabic grammar!'
                                : 'Keep practicing to improve!',
                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.white70,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 30),
                          _buildResultCard(
                            'Score',
                            '${quizProvider.score}/${quizProvider.totalQuestions}',
                            Icons.score,
                            const Color(0xFFFFD700),
                          ),
                          const SizedBox(height: 15),
                          _buildResultCard(
                            'Percentage',
                            '${percentage.toStringAsFixed(1)}%',
                            Icons.percent,
                            isGoodScore ? Colors.green : const Color(0xFFE65100),
                          ),
                          const SizedBox(height: 15),
                          _buildResultCard(
                            'Topic',
                            quizProvider.selectedTopic,
                            Icons.topic,
                            const Color(0xFFE65100),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 40),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () async {
                              await quizProvider.startQuiz(quizProvider.selectedTopic);
                              if (context.mounted) {
                                Navigator.pushReplacementNamed(context, '/quiz');
                              }
                            },
                            icon: const Icon(Icons.refresh),
                            label: const Text('Retry Quiz'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFE65100),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () {
                              quizProvider.resetQuiz();
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(builder: (context) => const HomeScreen()),
                                (route) => false,
                              );
                            },
                            icon: const Icon(Icons.home),
                            label: const Text('Home'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFFFD700),
                              foregroundColor: const Color(0xFF0A1931),
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        ),
                      ],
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

  Widget _buildResultCard(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFF1A2332),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color, width: 1),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFF0A1931),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: color, width: 1),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white70,
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}