import 'dart:async';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/question.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  DatabaseHelper._internal();

  factory DatabaseHelper() => _instance;

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'arab_quiz.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE questions(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        questionText TEXT NOT NULL,
        optionA TEXT NOT NULL,
        optionB TEXT NOT NULL,
        optionC TEXT NOT NULL,
        optionD TEXT NOT NULL,
        correctAnswerIndex INTEGER NOT NULL,
        topic TEXT NOT NULL
      )
    ''');

    await _insertSampleData(db);
  }

  Future<void> _insertSampleData(Database db) async {
    List<Question> sampleQuestions = [
      Question(
        questionText: "ما هو الفاعل في الجملة التالية: 'كتب الطالبُ الدرسَ'؟",
        optionA: "كتب",
        optionB: "الطالبُ",
        optionC: "الدرسَ",
        optionD: "لا يوجد فاعل",
        correctAnswerIndex: 1,
        topic: "Nahv",
      ),
      Question(
        questionText: "ما هو المفعول به في الجملة: 'قرأ أحمد الكتابَ'؟",
        optionA: "قرأ",
        optionB: "أحمد",
        optionC: "الكتابَ",
        optionD: "لا يوجد مفعول",
        correctAnswerIndex: 2,
        topic: "Nahv",
      ),
      Question(
        questionText: "ما هو جمع كلمة 'طالب'؟",
        optionA: "طلاب",
        optionB: "طالبون",
        optionC: "طلبة",
        optionD: "جميع ما سبق",
        correctAnswerIndex: 3,
        topic: "Sarf",
      ),
      Question(
        questionText: "ما هو مضارع الفعل 'كتب'؟",
        optionA: "يكتب",
        optionB: "كاتب",
        optionC: "مكتوب",
        optionD: "كتابة",
        correctAnswerIndex: 0,
        topic: "Sarf",
      ),
      Question(
        questionText: "ما هو إعراب كلمة 'سريعاً' في الجملة: 'جرى الولد سريعاً'؟",
        optionA: "فاعل",
        optionB: "مفعول به",
        optionC: "حال",
        optionD: "مضاف إليه",
        correctAnswerIndex: 2,
        topic: "Nahv",
      ),
    ];

    for (Question question in sampleQuestions) {
      await db.insert('questions', question.toMap());
    }
  }

  Future<int> insertQuestion(Question question) async {
    final db = await database;
    return await db.insert('questions', question.toMap());
  }

  Future<List<Question>> getAllQuestions() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('questions');
    return List.generate(maps.length, (i) => Question.fromMap(maps[i]));
  }

  Future<List<Question>> getQuestionsByTopic(String topic) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'questions',
      where: 'topic = ?',
      whereArgs: [topic],
    );
    return List.generate(maps.length, (i) => Question.fromMap(maps[i]));
  }

  Future<List<Question>> getRandomQuestions(String topic, int limit) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'questions',
      where: 'topic = ?',
      whereArgs: [topic],
      orderBy: 'RANDOM()',
      limit: limit,
    );
    return List.generate(maps.length, (i) => Question.fromMap(maps[i]));
  }

  Future<int> updateQuestion(Question question) async {
    final db = await database;
    return await db.update(
      'questions',
      question.toMap(),
      where: 'id = ?',
      whereArgs: [question.id],
    );
  }

  Future<int> deleteQuestion(int id) async {
    final db = await database;
    return await db.delete(
      'questions',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> close() async {
    final db = await database;
    db.close();
  }
}