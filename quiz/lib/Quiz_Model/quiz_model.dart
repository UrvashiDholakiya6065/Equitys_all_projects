class QuizModel {
  final int? id;
  final String? question;
  final List<String>? options;
  final String? correctAnswer;

  QuizModel({
    this.id,
    required this.question,
    required this.options,
    required this.correctAnswer,
  });


  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'question': question,
      'options': options?.join('|'),
      'correctAnswer': correctAnswer,
    };
  }

  factory QuizModel.fromJson(Map<String, dynamic> json) {
    return QuizModel(
      id: json['id'],
      question: json['question'],
      options: List<String>.from(json['options'].split('|')),
      correctAnswer: json['correctAnswer'],
    );
  }
}

class OptionModel {
  int id;
  String option;
  bool isSelected;

  OptionModel({this.id = 0, this.option = '',this.isSelected=false});
}
