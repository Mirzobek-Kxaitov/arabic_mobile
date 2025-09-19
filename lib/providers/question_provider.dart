import 'package:flutter/foundation.dart';
import '../models/question.dart';
import '../helpers/database_helper.dart';

class QuestionProvider with ChangeNotifier {
  final DatabaseHelper _databaseHelper = DatabaseHelper();

  List<Question> _questions = [];
  bool _isLoading = false;

  List<Question> get questions => _questions;
  bool get isLoading => _isLoading;

  Future<void> loadQuestions() async {
    _isLoading = true;
    notifyListeners();

    try {
      _questions = await _databaseHelper.getAllQuestions();
    } catch (e) {
      debugPrint('Error loading questions: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addQuestion(Question question) async {
    try {
      await _databaseHelper.insertQuestion(question);
      await loadQuestions();
    } catch (e) {
      debugPrint('Error adding question: $e');
    }
  }

  Future<void> updateQuestion(Question question) async {
    try {
      await _databaseHelper.updateQuestion(question);
      await loadQuestions();
    } catch (e) {
      debugPrint('Error updating question: $e');
    }
  }

  Future<void> deleteQuestion(int id) async {
    try {
      await _databaseHelper.deleteQuestion(id);
      await loadQuestions();
    } catch (e) {
      debugPrint('Error deleting question: $e');
    }
  }

  List<Question> getQuestionsByTopic(String topic) {
    return _questions.where((question) => question.topic == topic).toList();
  }
}