// import 'package:flutter/material.dart';
// import 'package:table_calendar/table_calendar.dart';
// import 'package:sqflite/sqflite.dart';
// import 'package:path/path.dart';
//
// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   final db = await openDatabase(
//     join(await getDatabasesPath(), 'slots.db'),
//     version: 1,
//     onCreate: (db, version) {
//       return db.execute('CREATE TABLE slots (id INTEGER PRIMARY KEY, date TEXT, time TEXT)');
//     },
//   );
//   runApp(MyApp(db));
// }
//
// class MyApp extends StatelessWidget {
//   final Database db;
//   MyApp(this.db);
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(home: HomePage(db));
//   }
// }
//
// class HomePage extends StatefulWidget {
//   final Database db;
//   HomePage(this.db);
//
//   @override
//   _HomePageState createState() => _HomePageState();
// }
//
// class _HomePageState extends State<HomePage> {
//   DateTime _selectedDate = DateTime.now();
//   List<String> bookedSlots = [];
//
//   final times = List.generate(12, (i) => '${9 + i}:00');
//
//   @override
//   void initState() {
//     super.initState();
//     loadSlots();
//   }
//
//   Future<void> loadSlots() async {
//     final dateStr = _selectedDate.toIso8601Satring().split('T')[0];
//     final result = await widget.db.query('slots', where: 'date = ?', whereArgs: [dateStr]);
//     setState(() {
//       bookedSlots = result.map((e) => e['time'].toString()).toList();
//     });
//   }
//
//   Future<void> bookSlot(String time) async {
//     if (bookedSlots.contains(time)) {
//       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Already booked!')));
//       return;
//     }
//     final dateStr = _selectedDate.toIso8601String().split('T')[0];
//     await widget.db.insert('slots', {'date': dateStr, 'time': time});
//     loadSlots();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Simple Slot Booking')),
//       body: Column(
//         children: [
//           TableCalendar(
//             firstDay: DateTime.utc(2020),
//             lastDay: DateTime.utc(2030),
//             focusedDay: _selectedDate,
//             selectedDayPredicate: (d) => isSameDay(d, _selectedDate),
//             onDaySelected: (sel, _) {
//               setState(() => _selectedDate = sel);
//               loadSlots();
//             },
//           ),
//           Text("Date: ${_selectedDate.toLocal().toString().split(' ')[0]}"),
//           Expanded(
//             child: ListView(
//               children: times.map((time) {
//                 return ListTile(
//                   title: Text('$time - ${int.parse(time.split(':')[0]) + 1}:00'),
//                   trailing: bookedSlots.contains(time)
//                       ? Text("Booked", style: TextStyle(color: Colors.red))
//                       : ElevatedButton(child: Text("Book"), onPressed: () => bookSlot(time)),
//                 );
//               }).toList(),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }