import 'package:demo_project/screens/login_page.dart';
import 'package:demo_project/screens/set_bp.dart';
import 'package:flutter/material.dart';

import '../services/auth_services.dart';
import '../widget/constants.dart';
import '../widget/spotted_container.dart';

class LandingPage extends StatefulWidget {
  final String? displayName;
  const LandingPage({super.key, this.displayName});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.endTop,
      floatingActionButton: InkWell(
        onTap: () {
          widget.displayName == "User"
              ? Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => const LoginPage()))
              : Auth().signOut(context);
        },
        child: Container(
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.inversePrimary,
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white,
                width: 5,
              ),
            ),
            child: Text(
              widget.displayName == "User" ? "Sign In" : "SignOut",
              style: const TextStyle(
                  color: Colors.white, fontWeight: FontWeight.w600),
            )),
      ),
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text(
          "Home",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 20),
            padding: const EdgeInsets.all(20),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(
                "Welcome ${widget.displayName} to",
                style:
                    const TextStyle(fontSize: 23, fontWeight: FontWeight.w800),
              ),
              const Text(
                "Blood Pressure - Yard",
                style: TextStyle(
                    color: Color.fromRGBO(149, 149, 149, 1),
                    fontSize: 23,
                    fontWeight: FontWeight.w800),
              ),
              Container(
                padding: const EdgeInsets.symmetric(vertical: 40),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                            builder: (_) => const SetBloodPressure(),
                          ),
                        );
                      },
                      child: ContainerWithSpots(
                        spots: [
                          Spot(screenWidth / 2.8, screenHeight / 10, 8),
                          Spot(screenWidth / 13, screenHeight / 20, 15),
                          Spot(screenWidth / 16, screenHeight / 7, 10),
                          Spot((screenWidth / 2) / 2, screenHeight / 3.6, 7),
                          Spot(screenWidth / 3, screenHeight / 28, 12),
                          Spot(screenWidth / 4, screenHeight / 6, 14),
                        ],
                        height: (screenWidth / 1.5),
                        color: blue,
                        isRadius: true,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(150),
                                color: Colors.white,
                              ),
                              child:
                                  Image.asset("assets/images/stethoscope.png"),
                            ),
                            Container(
                              padding: const EdgeInsets.all(10.0),
                              child: const Text(
                                " Set Blood Pressure",
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                            builder: (_) => const SetBloodPressure(),
                          ),
                        );
                      },
                      child: SizedBox(
                        width: (screenWidth / 2) - 30,
                        height: (screenWidth / 1.5),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            ContainerWithSpots(
                              isRadius: true,
                              spots: [
                                Spot(screenWidth / 2.8, screenHeight / 10, 15),
                                Spot(screenWidth / 13, screenHeight / 25, 14),
                                Spot(screenWidth / 3, screenHeight / 28, 8),
                                Spot(screenWidth / 5, screenHeight / 9, 7),
                              ],
                              height: ((screenWidth / 1.5) - 20) / 2,
                              color: purple,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  Container(
                                    width: 40,
                                    height: 40,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(150),
                                      color: Colors.white,
                                    ),
                                    child: const Icon(
                                      Icons.calendar_month_outlined,
                                      size: 30,
                                      color: darkpurple,
                                    ),
                                  ),
                                  SizedBox(
                                    width: ((screenWidth / 2) - 30) / 2,
                                    child: const Text(
                                      " Check Status",
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w800),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            ContainerWithSpots(
                              isRadius: true,
                              spots: [
                                Spot(screenWidth / 2.8, screenHeight / 10, 8),
                                Spot(screenWidth / 13, screenHeight / 25, 15),
                                Spot(screenWidth / 3, screenHeight / 28, 12),
                                Spot(screenWidth / 5, screenHeight / 9, 14),
                              ],
                              height: ((screenWidth / 1.5) - 20) / 2,
                              color: const Color.fromRGBO(178, 241, 155, 1),
                              child: SizedBox(
                                width: ((screenWidth / 2) - 30) / 2,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              ContainerWithSpots(
                isRadius: true,
                spots: [
                  Spot(screenWidth / 1.5, screenHeight / 10, 8),
                  Spot(screenWidth / 1.3, screenHeight / 20, 15),
                  Spot(screenWidth / 1.18, screenHeight / 7, 10),
                  Spot(screenWidth / 12, screenHeight / 5, 16),
                  Spot(screenWidth / 12, screenHeight / 15, 16),
                  Spot(screenWidth / 1.8, screenHeight / 6, 16),
                ],
                height: (screenHeight / 2) / 2,
                color: const Color.fromRGBO(244, 224, 183, 1),
                child: Container(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      SizedBox(
                        width: (screenWidth / 2),
                        child: const Text(
                          " Want to know about this app more",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w800),
                        ),
                      ),
                      SizedBox(
                        width: (screenWidth / 2) / 1.4,
                        child: const Center(
                          child: Text(
                            "About",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w700),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}
