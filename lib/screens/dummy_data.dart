// import 'package:demo_project/screens/readings_list.dart';
// import 'package:demo_project/widget/constants.dart';
// import 'package:flutter/material.dart';

// class DummyDataWidget extends StatefulWidget {
//   const DummyDataWidget({Key? key}) : super(key: key);

//   @override
//   _DummyDataWidgetState createState() => _DummyDataWidgetState();
// }

// class _DummyDataWidgetState extends State<DummyDataWidget> {
//   void addReadings(int sys, int dia, String date, String day, String time) {
//     db.collection("readingsMarch").add({
//       'date': date,
//       'day': day,
//       'time': time,
//       'diastolic': dia,
//       'systolic': sys
//     });
//   }

//   void addDummyReadings() {
//     // List of dummy blood pressure readings
//     List<Map<String, dynamic>> dummyReadings = [
//       {
//         "sys": 150,
//         "dia": 80,
//         "date": "01 April",
//         "day": "Mon",
//         "time": "02:30 PM"
//       },
//       {
//         "sys": 140,
//         "dia": 90,
//         "date": "01 April",
//         "day": "Mon",
//         "time": "11:30 PM"
//       },
//       {
//         "sys": 140,
//         "dia": 90,
//         "date": "02 April",
//         "day": "Tue",
//         "time": "02:30 PM"
//       },
//       {
//         "sys": 130,
//         "dia": 70,
//         "date": "02 April",
//         "day": "Tue",
//         "time": "11:30 PM"
//       },
//       {
//         "sys": 140,
//         "dia": 80,
//         "date": "03 April",
//         "day": "Wed",
//         "time": "02:30 PM"
//       },
//       {
//         "sys": 140,
//         "dia": 80,
//         "date": "03 April",
//         "day": "Wed",
//         "time": "11:30 PM"
//       },
//       {
//         "sys": 145,
//         "dia": 90,
//         "date": "04 April",
//         "day": "Thr",
//         "time": "02:30 PM"
//       },
//       {
//         "sys": 130,
//         "dia": 70,
//         "date": "04 April",
//         "day": "Thr",
//         "time": "11:30 PM"
//       },
//       {
//         "sys": 140,
//         "dia": 70,
//         "date": "05 April",
//         "day": "Fri",
//         "time": "02:30 PM"
//       },
//       {
//         "sys": 125,
//         "dia": 80,
//         "date": "05 April",
//         "day": "Fri",
//         "time": "11:30 PM"
//       },
//       {
//         "sys": 130,
//         "dia": 70,
//         "date": "06 April",
//         "day": "Sat",
//         "time": "02:30 PM"
//       },
//       {
//         "sys": 130,
//         "dia": 70,
//         "date": "06 April",
//         "day": "Sat",
//         "time": "11:30 PM"
//       },
//       {
//         "sys": 130,
//         "dia": 80,
//         "date": "07 April",
//         "day": "Sun",
//         "time": "02:30 PM"
//       },
//       {
//         "sys": 140,
//         "dia": 80,
//         "date": "07 April",
//         "day": "Sun",
//         "time": "11:30 PM"
//       },
//       {
//         "sys": 140,
//         "dia": 80,
//         "date": "08 April",
//         "day": "Mon",
//         "time": "02:30 PM"
//       },
//       {
//         "sys": 130,
//         "dia": 60,
//         "date": "08 April",
//         "day": "Mon",
//         "time": "11:30 PM"
//       },
//       {
//         "sys": 130,
//         "dia": 70,
//         "date": "09 April",
//         "day": "Tue",
//         "time": "02:30 PM"
//       },
//       {
//         "sys": 130,
//         "dia": 70,
//         "date": "09 April",
//         "day": "Tue",
//         "time": "11:30 PM"
//       },
//       {
//         "sys": 135,
//         "dia": 70,
//         "date": "10 April",
//         "day": "Wed",
//         "time": "02:30 PM"
//       },
//       {
//         "sys": 140,
//         "dia": 80,
//         "date": "10 April",
//         "day": "Wed",
//         "time": "11:30 PM"
//       },
//       {
//         "sys": 130,
//         "dia": 80,
//         "date": "11 April",
//         "day": "Thr",
//         "time": "02:30 PM"
//       },
//       {
//         "sys": 145,
//         "dia": 85,
//         "date": "11 April",
//         "day": "Thr",
//         "time": "11:30 PM"
//       },
//       {
//         "sys": 140,
//         "dia": 85,
//         "date": "12 April",
//         "day": "Fri",
//         "time": "02:30 PM"
//       },
//       {
//         "sys": 135,
//         "dia": 75,
//         "date": "12 April",
//         "day": "Fri",
//         "time": "11:30 PM"
//       },
//       {
//         "sys": 145,
//         "dia": 85,
//         "date": "13 April",
//         "day": "Sat",
//         "time": "02:30 PM"
//       },
//       {
//         "sys": 150,
//         "dia": 85,
//         "date": "13 April",
//         "day": "Sat",
//         "time": "11:30 PM"
//       },
//       {
//         "sys": 155,
//         "dia": 90,
//         "date": "14 April",
//         "day": "Sun",
//         "time": "02:30 PM"
//       },
//       {
//         "sys": 140,
//         "dia": 80,
//         "date": "14 April",
//         "day": "Sun",
//         "time": "11:30 PM"
//       },
//       {
//         "sys": 140,
//         "dia": 85,
//         "date": "15 April",
//         "day": "Mon",
//         "time": "02:30 PM"
//       },
//       {
//         "sys": 135,
//         "dia": 75,
//         "date": "15 April",
//         "day": "Mon",
//         "time": "11:30 PM"
//       },
//       {
//         "sys": 130,
//         "dia": 80,
//         "date": "16 April",
//         "day": "Tue",
//         "time": "02:30 PM"
//       },
//       {
//         "sys": 130,
//         "dia": 80,
//         "date": "16 April",
//         "day": "Tue",
//         "time": "11:30 PM"
//       },
//       {
//         "sys": 140,
//         "dia": 70,
//         "date": "17 April",
//         "day": "Wed",
//         "time": "02:30 PM"
//       },
//       {
//         "sys": 125,
//         "dia": 70,
//         "date": "17 April",
//         "day": "Wed",
//         "time": "11:30 PM"
//       },
//       {
//         "sys": 135,
//         "dia": 80,
//         "date": "18 April",
//         "day": "Thr",
//         "time": "02:30 PM"
//       },
//       {
//         "sys": 140,
//         "dia": 80,
//         "date": "18 April",
//         "day": "Thr",
//         "time": "11:30 PM"
//       },
//       {
//         "sys": 140,
//         "dia": 85,
//         "date": "19 April",
//         "day": "Fri",
//         "time": "02:30 PM"
//       },
//       {
//         "sys": 135,
//         "dia": 75,
//         "date": "19 April",
//         "day": "Fri",
//         "time": "11:30 PM"
//       },
//       {
//         "sys": 145,
//         "dia": 85,
//         "date": "20 April",
//         "day": "Sat",
//         "time": "02:30 PM"
//       },
//       {
//         "sys": 150,
//         "dia": 85,
//         "date": "20 April",
//         "day": "Sat",
//         "time": "11:30 PM"
//       },
//       {
//         "sys": 155,
//         "dia": 90,
//         "date": "21 April",
//         "day": "Sun",
//         "time": "02:30 PM"
//       },
//       {
//         "sys": 140,
//         "dia": 80,
//         "date": "21 April",
//         "day": "Sun",
//         "time": "11:30 PM"
//       },
//       {
//         "sys": 140,
//         "dia": 85,
//         "date": "22 April",
//         "day": "Mon",
//         "time": "02:30 PM"
//       },
//       {
//         "sys": 135,
//         "dia": 75,
//         "date": "22 April",
//         "day": "Mon",
//         "time": "11:30 PM"
//       },
//       {
//         "sys": 135,
//         "dia": 80,
//         "date": "23 April",
//         "day": "Tue",
//         "time": "02:30 PM"
//       },
//       {
//         "sys": 145,
//         "dia": 85,
//         "date": "23 April",
//         "day": "Tue",
//         "time": "11:30 PM"
//       },
//       {
//         "sys": 140,
//         "dia": 85,
//         "date": "24 April",
//         "day": "Wed",
//         "time": "02:30 PM"
//       },
//       {
//         "sys": 140,
//         "dia": 80,
//         "date": "24 April",
//         "day": "Wed",
//         "time": "11:30 PM"
//       },
//       {
//         "sys": 135,
//         "dia": 80,
//         "date": "25 April",
//         "day": "Thr",
//         "time": "02:30 PM"
//       },
//       {
//         "sys": 140,
//         "dia": 80,
//         "date": "25 April",
//         "day": "Thr",
//         "time": "11:30 PM"
//       },
//       {
//         "sys": 140,
//         "dia": 85,
//         "date": "26 April",
//         "day": "Fri",
//         "time": "02:30 PM"
//       },
//       {
//         "sys": 135,
//         "dia": 75,
//         "date": "26 April",
//         "day": "Fri",
//         "time": "11:30 PM"
//       },
//       {
//         "sys": 145,
//         "dia": 85,
//         "date": "27 April",
//         "day": "Sat",
//         "time": "02:30 PM"
//       },
//       {
//         "sys": 150,
//         "dia": 85,
//         "date": "27 April",
//         "day": "Sat",
//         "time": "11:30 PM"
//       },
//       {
//         "sys": 155,
//         "dia": 90,
//         "date": "28 April",
//         "day": "Sun",
//         "time": "02:30 PM"
//       },
//       {
//         "sys": 140,
//         "dia": 80,
//         "date": "28 April",
//         "day": "Sun",
//         "time": "11:30 PM"
//       },
//       {
//         "sys": 140,
//         "dia": 85,
//         "date": "29 April",
//         "day": "Mon",
//         "time": "02:30 PM"
//       },
//       {
//         "sys": 135,
//         "dia": 75,
//         "date": "29 April",
//         "day": "Mon",
//         "time": "11:30 PM"
//       },
//       {
//         "sys": 135,
//         "dia": 80,
//         "date": "30 April",
//         "day": "Tue",
//         "time": "02:30 PM"
//       },
//       {
//         "sys": 145,
//         "dia": 85,
//         "date": "30 April",
//         "day": "Tue",
//         "time": "11:30 PM"
//       },
//     ];

//     // Adding dummy readings
//     for (var reading in dummyReadings) {
//       addReadings(reading['sys'], reading['dia'], reading['date'],
//           reading['day'], reading['time']);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             ElevatedButton(
//               onPressed: () {
//                 addDummyReadings();
//               },
//               child: const Text("Add Dummy Readings"),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 Navigator.of(context).pushReplacement(
//                     MaterialPageRoute(builder: (_) => const ReadingsList()));
//               },
//               child: const Text("Readings"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
