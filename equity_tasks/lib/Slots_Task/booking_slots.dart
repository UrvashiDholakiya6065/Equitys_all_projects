import 'package:equity_tasks/Slots_Task/db_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class BookingSlots extends StatefulWidget {
  const BookingSlots({super.key});

  @override
  State<BookingSlots> createState() => _BookingSlotsState();
}

class _BookingSlotsState extends State<BookingSlots> {
  DateTime selectedDate = DateTime.now();
  List<String> bookedSlots = [];

  final times = List.generate(12, (i) => '${9 + i}:00');

  @override
  void initState() {
    super.initState();
    loadSlots();
  }

  Future<void> loadSlots() async {
    final dateStr = selectedDate.toIso8601String().split('T')[0];
    final result = await DbHelper2().readDb(dateFor: dateStr);
    setState(() {
      bookedSlots = result.map((e) => e['time'].toString()).toList();
    });
  }

  Future<void> bookSlot(String time) async {
    if (bookedSlots.contains(time)) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Already booked!')));
      return;
    }
    final dateStr = selectedDate.toIso8601String().split('T')[0];
    await DbHelper2().insertDb(date: dateStr, time: time, notes: 'hh');
    loadSlots();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Simple Slot Booking')),
      body: Column(
        children: [
          TableCalendar(
            firstDay: DateTime.utc(2020),
            lastDay: DateTime.utc(2030),
            focusedDay: selectedDate,
            selectedDayPredicate: (d) => isSameDay(d, selectedDate),
            onDaySelected: (sel, _) {
              setState(() => selectedDate = sel);
              loadSlots();
            },
            calendarBuilders: CalendarBuilders(
                markerBuilder: (context, date, event) {
                  final formated = date.toIso8601String().split('T')[0];
                  if (bookedSlots.contains(formated)) {
                    return Positioned(
                        bottom: 1,
                        child: Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle
                          ),
                        ));
                  }
                  return null;
                }

            ),
          ),
          Text("Date: ${selectedDate.toLocal().toString().split(' ')[0]}"),
          Expanded(
            child: ListView(
              children: times.map((time) {
                return ListTile(
                  title: Text('$time - ${int.parse(time.split(':')[0]) +
                      1}:00'),
                  trailing: bookedSlots.contains(time)
                      ? Text("Booked", style: TextStyle(color: Colors.red))
                      : ElevatedButton(
                      child: Text("Book"), onPressed: () => bookSlot(time)),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
