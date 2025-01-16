import 'package:demo_project/home_base_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../widget/spotted_container.dart';

class SplashScreen extends StatefulWidget {
  final int timer;
  const SplashScreen({super.key, required this.timer});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    Future.delayed(Duration(seconds: widget.timer), () {
      Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const HomePageBase()));
    });
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    Orientation orientation = MediaQuery.of(context).orientation;
    return Scaffold(
      body: Column(
        children: [
          ContainerWithSpots(
            height: screenHeight / 1.7,
            color: Theme.of(context).colorScheme.inversePrimary,
            spots: [
              Spot(screenWidth / 1.5, screenHeight / 10, 10),
              Spot(screenWidth / 1.3, screenHeight / 20, 17),
              Spot(screenWidth / 1.18, screenHeight / 7, 12),
              Spot(screenWidth / 12, screenHeight / 5, 18),
              Spot(screenWidth / 12, screenHeight / 15, 16),
              Spot(screenWidth / 1.8, screenHeight / 6, 12),
              Spot(screenWidth / 1.5, screenHeight / 2, 10),
              Spot(screenWidth / 1.3, screenHeight / 3, 17),
              Spot(screenWidth / 1.18, screenHeight / 4, 12),
              Spot(screenWidth / 12, screenHeight / 1.8, 18),
              Spot(screenWidth / 4, screenHeight / 2, 16),
            ],
            isRadius: false,
            child: Center(
              child: Container(
                margin: orientation == Orientation.portrait
                    ? const EdgeInsets.only(top: 80)
                    : const EdgeInsets.only(top: 15),
                width: orientation == Orientation.portrait
                    ? screenWidth / 2
                    : screenHeight / 3,
                height: orientation == Orientation.portrait
                    ? screenWidth / 2
                    : screenHeight / 3,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(150),
                  color: Colors.white,
                ),
                child: Image.asset("assets/images/stethoscope.png"),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 20),
            width: screenWidth,
            height: screenHeight / 2.69,
            child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  const Text(
                    "BLOOD PRESSURE",
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800),
                  ),
                  Image.asset(
                    "assets/images/blood.png",
                    width: 30, // Adjust the width as needed
                    height: 30, // Adjust the height as needed
                    fit: BoxFit.contain,
                  ),
                  Container(
                    alignment: Alignment.center,
                    width: screenWidth / 1.5,
                    child: const Text(
                      "Keep Record of your Blood Pressure ",
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.w400),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Container(
                    width: screenWidth / 1.7,
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Center(
                      child: Container(
                        decoration: const BoxDecoration(
                          color: Color.fromRGBO(32, 178, 170, 1),
                          borderRadius: BorderRadius.all(
                            Radius.circular(20),
                          ),
                        ),
                        padding: const EdgeInsets.symmetric(
                            vertical: 10.0, horizontal: 35.0),
                        child: const Text(
                          "GET STARTED",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ),
                ]),
          ),
        ],
      ),
    );
  }
}
