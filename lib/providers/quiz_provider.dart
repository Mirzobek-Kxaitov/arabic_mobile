import 'package:flutter/foundation.dart';
import '../models/question.dart';
import '../helpers/database_helper.dart';

class QuizProvider with ChangeNotifier {
  final DatabaseHelper _databaseHelper = DatabaseHelper();

  List<Question> _questions = [];
  int _currentQuestionIndex = 0;
  int _score = 0;
  bool _quizCompleted = false;
  String _selectedTopic = '';
  int? _selectedAnswerIndex;
  bool _answerSubmitted = false;

  List<Question> get questions => _questions;
  int get currentQuestionIndex => _currentQuestionIndex;
  Question? get currentQuestion =>
      _questions.isNotEmpty ? _questions[_currentQuestionIndex] : null;
  int get score => _score;
  bool get quizCompleted => _quizCompleted;
  String get selectedTopic => _selectedTopic;
  int? get selectedAnswerIndex => _selectedAnswerIndex;
  bool get answerSubmitted => _answerSubmitted;
  int get totalQuestions => _questions.length;

  Future<void> startQuiz(String topic) async {
    _selectedTopic = topic;
    _questions = await _databaseHelper.getRandomQuestions(topic, 10);
    _currentQuestionIndex = 0;
    _score = 0;
    _quizCompleted = false;
    _selectedAnswerIndex = null;
    _answerSubmitted = false;
    notifyListeners();
  }

  void selectAnswer(int answerIndex) {
    if (!_answerSubmitted) {
      _selectedAnswerIndex = answerIndex;
      notifyListeners();
    }
  }

  void submitAnswer() {
    if (_selectedAnswerIndex != null && !_answerSubmitted) {
      _answerSubmitted = true;
      if (_selectedAnswerIndex == currentQuestion?.correctAnswerIndex) {
        _score++;
      }
      notifyListeners();
    }
  }

  void nextQuestion() {
    if (_currentQuestionIndex < _questions.length - 1) {
      _currentQuestionIndex++;
      _selectedAnswerIndex = null;
      _answerSubmitted = false;
    } else {
      _quizCompleted = true;
    }
    notifyListeners();
  }

  void resetQuiz() {
    _questions.clear();
    _currentQuestionIndex = 0;
    _score = 0;
    _quizCompleted = false;
    _selectedTopic = '';
    _selectedAnswerIndex = null;
    _answerSubmitted = false;
    notifyListeners();
  }

  double get scorePercentage {
    if (_questions.isEmpty) return 0.0;
    return (_score / _questions.length) * 100;
  }
}