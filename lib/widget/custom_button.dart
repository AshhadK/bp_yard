import 'package:demo_project/widget/constants.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String text;
  // ignore: prefer_typing_uninitialized_variables
  final onPressed;
  final color;
  final bool isLoading;
  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    required this.color,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ButtonStyle(
        shape: MaterialStateProperty.all<RoundedRectangleBorder>(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
                15), // Set your desired border radius here
          ),
        ),
        backgroundColor: MaterialStateProperty.all<Color>(
            color), // Set the desired color here
      ),
      onPressed: onPressed,
      child: Center(
        child: Stack(children: [
          Visibility(
            visible: isLoading ? false : true,
            child: Text(
              text,
              style: const TextStyle(
                  color: white, fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ),
          Visibility(
            visible: isLoading,
            child: const Center(
              child: SizedBox(
                height: 20.0,
                width: 20.0,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 3.0,
                ),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}
