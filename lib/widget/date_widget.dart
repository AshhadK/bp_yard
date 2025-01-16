import 'package:flutter/material.dart';

import 'constants.dart';

class MyDateWidget extends StatefulWidget {
  final String date;
  const MyDateWidget({Key? key, required this.date})
      : super(key: key); // Fix the constructor syntax

  @override
  State<MyDateWidget> createState() => _MyDateWidgetState();
}

class _MyDateWidgetState extends State<MyDateWidget> {
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    // Move _formattedDate here

    return Stack(
      children: [
        Container(
          margin: EdgeInsets.only(top: screenWidth / 14, bottom: 10),
          width: double.infinity,
          height: screenWidth / 8,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(40),
            border: Border.all(color: blue, width: 4.0),
          ),
          child: Center(
            child: Text(
              widget.date,
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ),
        Positioned(
          top: 3,
          left: 30,
          child: Container(
            color: Theme.of(context).scaffoldBackgroundColor,
            padding: const EdgeInsets.all(12),
            child: const Text(
              "Date",
              style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
            ),
          ),
        ),
      ],
    );
  }
}
