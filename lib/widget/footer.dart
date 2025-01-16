import 'package:flutter/material.dart';
import 'spotted_container.dart';

class Footer extends StatelessWidget {
  final Widget page;
  final String? title;
  const Footer({super.key, required this.page, this.title});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Column(children: [
      ContainerWithSpots(
        height: screenWidth / 2.3,
        color: Theme.of(context).colorScheme.inversePrimary,
        spots: [
          Spot(screenWidth / 1.5, screenHeight / 10, 8),
          Spot(screenWidth / 1.3, screenHeight / 20, 15),
          Spot(screenWidth / 1.18, screenHeight / 7, 10),
          Spot(screenWidth / 12, screenHeight / 5, 16),
          Spot(screenWidth / 12, screenHeight / 15, 16),
          Spot(screenWidth / 1.8, screenHeight / 6, 16),
        ],
        isRadius: true,
        child: Container(
          margin: const EdgeInsets.all(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              SizedBox(
                width: screenWidth / 2,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pushReplacement(
                        MaterialPageRoute(builder: (_) => page));
                  },
                  child: Text(title!),
                ),
              ),
            ],
          ),
        ),
      ),
    ]);
  }
}
