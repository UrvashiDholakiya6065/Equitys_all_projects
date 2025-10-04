import 'package:get/get.dart';
import 'db_helper.dart';
import 'model.dart';

class HabitController extends GetxController {
  var habitList = <HabitModel>[].obs;

  @override
  void onInit() {
    loadHabits();
    super.onInit();
  }

  void loadHabits() async {
    habitList.value = await HabitDbHelper.getHabits();
  }

  Future<void> addHabit(HabitModel habit) async {
    await HabitDbHelper.insertHabit(habit);
    loadHabits();
  }

  Future<void> updateHabit(HabitModel habit) async {
    await HabitDbHelper.updateHabit(habit);
    loadHabits();
  }

  Future<void> deleteHabit(int id) async {
    await HabitDbHelper.deleteHabit(id);
    loadHabits();
  }

  void toggleToday(int habitId) async {
    final today = DateTime.now().toIso8601String().substring(0, 10);
    final habit = habitList.firstWhere((h) => h.id == habitId);
    List<String> updatedDates = List.from(habit.completedDates);

    if (updatedDates.contains(today)) {
      updatedDates.remove(today);
    } else {
      updatedDates.add(today);
    }

    final updated = HabitModel(
      id: habit.id,
      name: habit.name,
      frequency: habit.frequency,
      icon: habit.icon,
      color: habit.color,
      startDate: habit.startDate,
      completedDates: updatedDates,
    );

    await updateHabit(updated);
  }
}

