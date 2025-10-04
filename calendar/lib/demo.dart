// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:table_calendar/table_calendar.dart';
//
// class Demo extends StatefulWidget {
//   const Demo({super.key});
//
//   @override
//   State<Demo> createState() => _DemoState();
// }
//
// class _DemoState extends State<Demo> {
//
//   late DateTime _selectedDay;
//   late DateTime _focuseDay;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Calendar')),
//       body: Column(
//         children: [
//           TableCalendar(
//             firstDay: DateTime.utc(2010, 10, 16),
//             lastDay: DateTime.utc(2030, 3, 14),
//             focusedDay: _focuseDay,
//
//             onDaySelected: (selectedDay, focusedDay) {
//               setState(() {
//                 _selectedDay = selectedDay;
//                 _focuseDay = focusedDay;
//               });
//             },
//             selectedDayPredicate: (day){
//                  return isSameDay(_selectedDay, day);
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }
