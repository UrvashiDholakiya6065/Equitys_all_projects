import 'dart:convert';

class HabitModel {
  int? id;
  String name;
  String frequency;
  String icon;
  String color;
  String startDate;
  List<String> completedDates;

  HabitModel({
    this.id,
    required this.name,
    required this.frequency,
    required this.icon,
    required this.color,
    required this.startDate,
    required this.completedDates,
  });

  factory HabitModel.fromMap(Map<String, dynamic> map) {
    return HabitModel(
      id: map['id'],
      name: map['name'],
      frequency: map['frequency'],
      icon: map['icon'],
      color: map['color'],
      startDate: map['startDate'],
      completedDates: List<String>.from(jsonDecode(map['completedDates'] ?? '[]')),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'frequency': frequency,
      'icon': icon,
      'color': color,
      'startDate': startDate,
      'completedDates': jsonEncode(completedDates),
    };
  }
}
