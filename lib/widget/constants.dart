import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

const lightseagreen = Color.fromRGBO(32, 178, 170, 1);
const darkseagreen = Color.fromARGB(255, 35, 104, 108);
const blue = Color.fromRGBO(110, 203, 251, 1);
const purple = Color.fromRGBO(189, 152, 255, 1);
const darkpurple = Color.fromARGB(255, 100, 33, 218);
const black = Colors.black;
const white = Colors.white;

FirebaseFirestore db = FirebaseFirestore.instance;
showAlertDialog(
    BuildContext context, String title, String content, bool warning) {
  // set up the buttons
  Widget confirmButton = TextButton(
    child: Text("OK"),
    onPressed: () {
      Navigator.pop(context);
    },
  );

  // set up the AlertDialog
  AlertDialog alert = AlertDialog(
    title: Text(title,
        style: TextStyle(color: warning ? Colors.red : Colors.green)),
    content: Text(content),
    actions: [
      confirmButton,
    ],
  );

  // show the dialog
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return alert;
    },
  );
}
