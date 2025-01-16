import 'package:demo_project/home_base_page.dart';
import 'package:flutter/material.dart';

String name = "User";

class MyScaffold extends StatelessWidget {
  final String title;
  final Widget body;
  final String? displayName;
  final IconData? icon;
  final Function? onPressed;
  final Widget? addFloating;
  const MyScaffold({
    super.key,
    required this.title,
    required this.body,
    this.addFloating,
    this.displayName,
    this.icon,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.endTop,
      floatingActionButton: InkWell(
        onTap: () {
          if (onPressed != null) {
            onPressed!();
          } else {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (_) => const HomePageBase(),
              ),
            );
          }
        },
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.inversePrimary,
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.white,
              width: 5,
            ),
          ),
          child: Icon(
            icon ?? Icons.home,
            color: Colors.white,
          ),
        ),
      ),
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(
          title,
          style:
              const TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
        ),
      ),
      body: body,
    );
  }
}
