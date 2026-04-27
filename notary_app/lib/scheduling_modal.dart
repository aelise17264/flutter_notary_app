import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class SchedulingModal extends StatefulWidget {
  const SchedulingModal({super.key});
  static const List<String> docTypes = [
    "Acknowledgement",
    "Affirmation",
    "Certified Photocopy",
    "Oath",
    "Not Sure",
  ];

  @override
  State<SchedulingModal> createState() => _SchedulingModalState();
}

class _SchedulingModalState extends State<SchedulingModal> {
  //apt state
  DateTime? _aptDate;
  TimeOfDay? _aptTime;
  String amPmTime = "";
  DayPeriod currentPeriod = DayPeriod.am;

  final DateTime startDate = DateTime.now();
  String _selectedDocType = SchedulingModal.docTypes[0];

  void _getTime() async {
    // final startTime = DateFormat.Hm().format(startDate);
    final selectedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    // DateTime timeOnly(DateTime selectedTime) {
    //   return DateTime(selectedTime.hour, selectedTime.minute,);
    // }
    // final DateTime finalTime = DateTime(
    //   selectedTime!.hour, selectedTime.minute
    // );
    setState(() {
      _aptTime = selectedTime!;
      currentPeriod = selectedTime.period;

    });
  }

  void _getDate() async {
    final selectedDate = await showDatePicker(
      context: context,
      firstDate: startDate,
      lastDate: DateTime(startDate.year + 1, startDate.month, startDate.day),
    );
    DateTime dateOnly(DateTime selectedDate) {
      return DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
    }

    setState(() {
      _aptDate = dateOnly(selectedDate!);

    });
  }

  final dateFormatter = DateFormat(
    'EEEE, MMM, d, '
    'yyyy',
  );

  // final timeFormatter = DateFormat('hh:mm a');

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xffFFF5F2),

        borderRadius: BorderRadius.circular(20),
      ),
      height: MediaQuery.of(context).size.height * 0.5,
      width: MediaQuery.of(context).size.width * 0.8,
      child: Padding(
        padding: const EdgeInsetsGeometry.fromLTRB(38, 48, 38, 16),
        child: Column(
          children: [
            Text("Schedule Your Appointment:"),
            SizedBox(height: 20.0),
            TextField(decoration: InputDecoration(label: Text("Your Name: "))),
            SizedBox(height: 10.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text("Date & Time: "),
                // date picker
                IconButton(
                  onPressed: _getDate,
                  icon: Icon(Icons.calendar_month),
                ),

                Text(
                  _aptDate == null
                      ? 'No Date Selected'
                      : dateFormatter.format(_aptDate!),
                ),
                
                // time picker
                IconButton(
                  onPressed: _getTime,
                  icon: Icon(Icons.query_builder_outlined),
                ),
                Text(
                  _aptTime == null
                      ? 'No Time Selected'
                      : 
                      // amPmTime
                      '${_aptTime!.hourOfPeriod.toString().padLeft(2, '0')} : ${_aptTime!.minute.toString().padLeft(2, '0')} ${currentPeriod.name.toUpperCase()}',
                ),
              ],
            ),

            SizedBox(height: 10.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text("Document type: "),
                DropdownButton(
                  value: _selectedDocType,
                  items: SchedulingModal.docTypes.map((String doc) {
                    return DropdownMenuItem<String>(
                      value: doc,
                      child: Text(doc),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      if (value == null) {
                        _selectedDocType = "";
                      } else {
                        _selectedDocType = value;
                      }
                    });
                  },
                ),
              ],
            ),
            SizedBox(height: 10.0),
            TextField(
              decoration: InputDecoration(label: Text("Where to meet: ")),
            ),
            SizedBox(height: 30.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.mail),
                  label: const Text("Send"),
                ),
                SizedBox(width: 10.0),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.close),
                  label: const Text("Cancel"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
