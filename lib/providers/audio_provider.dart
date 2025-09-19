import 'package:flutter/foundation.dart';

class AudioProvider extends ChangeNotifier {
  List<Map<String, dynamic>> _audioTests = [];
  bool _isLoading = false;

  List<Map<String, dynamic>> get audioTests => _audioTests;
  bool get isLoading => _isLoading;

  Future<void> loadAudioTests() async {
    _isLoading = true;
    notifyListeners();

    // Simulate loading delay
    await Future.delayed(const Duration(milliseconds: 1000));

    // Sample audio tests (bu yerda kerak bo'lsa real ma'lumotlar bazasidan yuklanadi)
    _audioTests = [
      {
        'id': '1',
        'title': 'Arab tili tinglab tushunish - A1',
        'description': 'Boshlang\'ich daraja uchun tinglash mashqi',
        'duration': '5 min',
        'level': 'A1',
        'audioUrl': 'assets/audio/test1.mp3',
        'questions': [
          {
            'question': 'Dialogda nechta odam gaplashmoqda?',
            'options': ['1', '2', '3', '4'],
            'correct': 1
          }
        ]
      },
      {
        'id': '2',
        'title': 'Arab tili tinglab tushunish - A2',
        'description': 'Boshlang\'ich-o\'rta daraja uchun tinglash mashqi',
        'duration': '8 min',
        'level': 'A2',
        'audioUrl': 'assets/audio/test2.mp3',
        'questions': [
          {
            'question': 'Suhbatda qaysi mavzu haqida gap ketmoqda?',
            'options': ['Ta\'lim', 'Ish', 'Oila', 'Sport'],
            'correct': 0
          }
        ]
      },
      {
        'id': '3',
        'title': 'Arab tili tinglab tushunish - B1',
        'description': 'O\'rta daraja uchun tinglash mashqi',
        'duration': '12 min',
        'level': 'B1',
        'audioUrl': 'assets/audio/test3.mp3',
        'questions': [
          {
            'question': 'Ma\'ruzachining asosiy g\'oyasi nima?',
            'options': ['Tarix haqida', 'Fan haqida', 'San\'at haqida', 'Siyosat haqida'],
            'correct': 2
          }
        ]
      }
    ];

    _isLoading = false;
    notifyListeners();
  }

  Map<String, dynamic>? getTestById(String id) {
    try {
      return _audioTests.firstWhere((test) => test['id'] == id);
    } catch (e) {
      return null;
    }
  }

  void clearTests() {
    _audioTests.clear();
    notifyListeners();
  }
}