class Question {
  final int? id;
  final String questionText;
  final String optionA;
  final String optionB;
  final String optionC;
  final String optionD;
  final int correctAnswerIndex;
  final String topic;

  Question({
    this.id,
    required this.questionText,
    required this.optionA,
    required this.optionB,
    required this.optionC,
    required this.optionD,
    required this.correctAnswerIndex,
    required this.topic,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'questionText': questionText,
      'optionA': optionA,
      'optionB': optionB,
      'optionC': optionC,
      'optionD': optionD,
      'correctAnswerIndex': correctAnswerIndex,
      'topic': topic,
    };
  }

  factory Question.fromMap(Map<String, dynamic> map) {
    return Question(
      id: map['id'],
      questionText: map['questionText'],
      optionA: map['optionA'],
      optionB: map['optionB'],
      optionC: map['optionC'],
      optionD: map['optionD'],
      correctAnswerIndex: map['correctAnswerIndex'],
      topic: map['topic'],
    );
  }

  List<String> get options => [optionA, optionB, optionC, optionD];

  String get correctAnswer => options[correctAnswerIndex];

  Question copyWith({
    int? id,
    String? questionText,
    String? optionA,
    String? optionB,
    String? optionC,
    String? optionD,
    int? correctAnswerIndex,
    String? topic,
  }) {
    return Question(
      id: id ?? this.id,
      questionText: questionText ?? this.questionText,
      optionA: optionA ?? this.optionA,
      optionB: optionB ?? this.optionB,
      optionC: optionC ?? this.optionC,
      optionD: optionD ?? this.optionD,
      correctAnswerIndex: correctAnswerIndex ?? this.correctAnswerIndex,
      topic: topic ?? this.topic,
    );
  }
}