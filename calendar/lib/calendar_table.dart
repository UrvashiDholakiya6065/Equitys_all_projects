import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class CalendarTable extends StatefulWidget {
  const CalendarTable({super.key});

  @override
  State<CalendarTable> createState() => _CalendarTableState();
}

class _CalendarTableState extends State<CalendarTable> {
  DateTime today = DateTime.now();

  List<Map<String, dynamic>> eventList = [];
  Map<String, dynamic>? dateevent;
  List<String> filteredEvents =[];

  bool _hasEvents(DateTime date) {
    return eventList.any((event) => isSameDay(event['date'], date));
  }

  void filterEvents() {
    filteredEvents = [];
    dateevent = null;
    for (var item in eventList) {
      if (item['date'] == today) {
        dateevent = item;
        filteredEvents = List<String>.from(item['events']);
        break;
      }
    }
    setState(() {});
  }

  void _onDaySelected(DateTime selectedDay, DateTime focusDay) {
    setState(() {
      today = selectedDay;
      filterEvents();
    });
  }

  TextEditingController eventController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Calendar'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20.0),
            child: GestureDetector(
              onTap: () {
                _showMyDialog();
              },
              child: Icon(CupertinoIcons.add),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(today.toString().split(" ")[0]),
            Container(
              // color: Colors.red,
              child: TableCalendar(
                calendarBuilders: CalendarBuilders(
                  markerBuilder: (context,date,events){
                    if(_hasEvents(date)){
                      return Positioned(child: Container(
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle
                        ),
                      ));
                    }
                    return SizedBox();
                  }
                ),
                headerStyle: HeaderStyle(
                  formatButtonVisible: false,
                  titleCentered: true,
                ),
                focusedDay: today,
                firstDay: DateTime(2005),
                lastDay: DateTime(2026),
                selectedDayPredicate: (day) {
                  return isSameDay(today, day);
                },
                onDaySelected: _onDaySelected,
              ),
            ),
            SingleChildScrollView(
              child: Expanded(
                child: dateevent==null?Text("No data") : Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(dateevent!['date'].toString().split(" ")[0]),
                    ListView.builder(
                      shrinkWrap: true,
                      itemCount: dateevent!['events'].length,
                      itemBuilder: (context, index) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(dateevent!['events'][index]),
                          ],
                        );
                      },),
                  ],
                ),
              ),
            ),
        
          ],
        ),
      ),
    );
  }

  Future<void> _showMyDialog() async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Event'),
          content: TextFormField(
            controller: eventController,
            decoration: InputDecoration(hintText: "Input Event"),
          ),

          actions: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: Text('Cancel'),
                ),


                TextButton(
                  child: const Text('Add'),
                  onPressed: () {
                    bool dateExists = false;

                    for (var event in eventList) {
                      if (event['date'] == today) {
                        event['events'].add(eventController.text);
                        dateExists = true;
                        break;
                      }
                    }
                    if (!dateExists) {
                      eventList.add({
                        'date': today,
                        'events': [eventController.text],
                      });
                    }

                    setState(() {});
                    filterEvents();
                    Navigator.of(context).pop();
                    eventController.clear();
                  },
                ),


                    ],
            ),
          ],
        );
      },
    );
  }
}
