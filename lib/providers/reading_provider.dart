import 'package:flutter/foundation.dart';

class ReadingProvider extends ChangeNotifier {
  List<Map<String, dynamic>> _readingTests = [];
  bool _isLoading = false;

  List<Map<String, dynamic>> get readingTests => _readingTests;
  bool get isLoading => _isLoading;

  Future<void> loadReadingTests() async {
    _isLoading = true;
    notifyListeners();

    // Simulate loading delay
    await Future.delayed(const Duration(milliseconds: 1000));

    // Sample reading tests (bu yerda kerak bo'lsa real ma'lumotlar bazasidan yuklanadi)
    _readingTests = [
      {
        'id': '1',
        'title': 'Arab tili matnini tushunish - A1',
        'description': 'Boshlang\'ich daraja uchun o\'qish mashqi',
        'level': 'A1',
        'wordCount': '~300 so\'z',
        'preview': 'هذا نص بسيط للمبتدئين في اللغة العربية. يحتوي على كلمات أساسية ومفردات مهمة...',
        'content': '''هذا نص بسيط للمبتدئين في اللغة العربية. يحتوي على كلمات أساسية ومفردات مهمة للحياة اليومية.

في هذا النص، سنتعلم عن الأسرة والبيت والمدرسة. هذه الموضوعات مهمة جداً للطلاب المبتدئين.

الأسرة تتكون من الأب والأم والأطفال. البيت هو المكان الذي نعيش فيه. المدرسة هي المكان الذي نتعلم فيه.''',
        'questions': [
          {
            'question': 'Matn kimlar uchun mo\'ljallangan?',
            'options': ['Boshlang\'ichilar', 'O\'rta daraja', 'Yuqori daraja', 'Barcha darajalar'],
            'correct': 0
          },
          {
            'question': 'Matnda qaysi mavzular haqida gap ketgan?',
            'options': ['Sport va san\'at', 'Oila, uy va maktab', 'Ish va biznes', 'Sayohat va dam olish'],
            'correct': 1
          }
        ]
      },
      {
        'id': '2',
        'title': 'Arab tili matnini tushunish - A2',
        'description': 'Boshlang\'ich-o\'rta daraja uchun o\'qish mashqi',
        'level': 'A2',
        'wordCount': '~450 so\'z',
        'preview': 'في مدينة القاهرة، عاصمة مصر، يعيش أحمد مع أسرته الصغيرة. يذهب كل يوم إلى العمل...',
        'content': '''في مدينة القاهرة، عاصمة مصر، يعيش أحمد مع أسرته الصغيرة. يذهب كل يوم إلى العمل في شركة كبيرة.

أحمد مهندس ماهر، يحب عمله كثيراً. زوجته فاطمة معلمة في المدرسة الابتدائية. لديهما طفلان: ولد اسمه محمد وبنت اسمها عائشة.

في أوقات الفراغ، تحب الأسرة الذهاب إلى الحدائق والمتاحف. يقضون وقتاً ممتعاً معاً في نهاية الأسبوع.''',
        'questions': [
          {
            'question': 'Ahmad qaysi shaharda yashaydi?',
            'options': ['Bagdod', 'Qohira', 'Damashq', 'Bayrut'],
            'correct': 1
          },
          {
            'question': 'Ahmad qanday kasb bilan shug\'ullanadi?',
            'options': ['O\'qituvchi', 'Shifokor', 'Muhandis', 'Advokat'],
            'correct': 2
          }
        ]
      },
      {
        'id': '3',
        'title': 'Arab tili matnini tushunish - B1',
        'description': 'O\'rta daraja uchun o\'qish mashqi',
        'level': 'B1',
        'wordCount': '~600 so\'z',
        'preview': 'التعليم في الوطن العربي يشهد تطوراً مستمراً، حيث تسعى الدول العربية إلى تحسين جودة التعليم...',
        'content': '''التعليم في الوطن العربي يشهد تطوراً مستمراً، حيث تسعى الدول العربية إلى تحسين جودة التعليم وتطوير المناهج الدراسية.

في السنوات الأخيرة، أصبحت التكنولوجيا جزءاً مهماً من العملية التعليمية. تستخدم المدارس والجامعات أحدث الوسائل التقنية لتحسين طرق التدريس.

كما تولي الحكومات اهتماماً خاصاً بتدريب المعلمين وتطوير قدراتهم المهنية. هذا يساعد على رفع مستوى التعليم وجعله أكثر فعالية.

من ناحية أخرى، تواجه أنظمة التعليم في المنطقة تحديات مختلفة، منها نقص الموارد المالية وحاجة البنية التحتية إلى التطوير.''',
        'questions': [
          {
            'question': 'Arab mamlakatlarida ta\'limga qanday e\'tibor berilmoqda?',
            'options': ['Kam e\'tibor', 'Doimiy rivojlantirish', 'Hech qanday o\'zgarish yo\'q', 'Faqat moliyaviy yordam'],
            'correct': 1
          },
          {
            'question': 'Ta\'lim sohasida qanday qiyinchiliklar bor?',
            'options': ['Faqat texnologik muammolar', 'Moliyaviy va infratuzilma muammolari', 'O\'qituvchilar yetishmovchiligi', 'Talabalar soni ko\'pligi'],
            'correct': 1
          }
        ]
      }
    ];

    _isLoading = false;
    notifyListeners();
  }

  Map<String, dynamic>? getTestById(String id) {
    try {
      return _readingTests.firstWhere((test) => test['id'] == id);
    } catch (e) {
      return null;
    }
  }

  void clearTests() {
    _readingTests.clear();
    notifyListeners();
  }
}