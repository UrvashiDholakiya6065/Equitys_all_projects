import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controller.dart';
import 'model.dart';

class AddHabitScreen extends StatefulWidget {
  @override
  _AddHabitScreenState createState() => _AddHabitScreenState();
}

class _AddHabitScreenState extends State<AddHabitScreen> {
  final _nameController = TextEditingController();
  final _controller = Get.find<HabitController>();

  Color _selectedColor = Colors.blue;
  IconData _selectedIcon = Icons.star;

  final List<IconData> _iconOptions = [
    Icons.fitness_center,
    Icons.book,
    Icons.water,
    Icons.fastfood,
    Icons.brush,
    Icons.star,
    Icons.run_circle,
    Icons.self_improvement,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Habit")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Habit name input
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: 'Habit Name',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),

            // Color picker
            Row(
              children: [
                Text("Color: "),
                GestureDetector(
                  onTap: () async {
                    Color? picked = await showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: Text("Pick a color"),
                        content: SingleChildScrollView(
                          child: Wrap(
                            spacing: 8,
                            children: Colors.primaries
                                .map((color) => GestureDetector(
                              onTap: () => Navigator.pop(context, color),
                              child: Container(
                                width: 30,
                                height: 30,
                                decoration: BoxDecoration(
                                  color: color,
                                  shape: BoxShape.circle,
                                  border: Border.all(color: Colors.black12),
                                ),
                              ),
                            ))
                                .toList(),
                          ),
                        ),
                      ),
                    );
                    if (picked != null) {
                      setState(() {
                        _selectedColor = picked;
                      });
                    }
                  },
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: _selectedColor,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.black),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),

            // Icon picker
            Text("Select Icon"),
            Wrap(
              spacing: 10,
              children: _iconOptions.map((iconData) {
                return GestureDetector(
                  onTap: () => setState(() => _selectedIcon = iconData),
                  child: Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: _selectedIcon == iconData ? Colors.blue : Colors.grey,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(iconData),
                  ),
                );
              }).toList(),
            ),
            Spacer(),

            // Save button
            ElevatedButton(
              onPressed: () {
                if (_nameController.text.trim().isEmpty) {
                  Get.snackbar("Error", "Habit name cannot be empty");
                  return;
                }

                final newHabit = HabitModel(
                  id: DateTime.now().millisecondsSinceEpoch,
                  name: _nameController.text.trim(),
                  color: _selectedColor.value.toString(),
                  icon: _selectedIcon.codePoint.toString(),
                  completedDates: [], frequency: '', startDate: '',
                );

                _controller.addHabit(newHabit);
                Get.back();
              },
              style: ElevatedButton.styleFrom(minimumSize: Size(double.infinity, 50)),
              child: Text("Save Habit"),
            ),
          ],
        ),
      ),
    );
  }
}
