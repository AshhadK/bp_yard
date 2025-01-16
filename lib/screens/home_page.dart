import 'package:demo_project/screens/login_page.dart';
import 'package:demo_project/screens/set_bp.dart';
import 'package:demo_project/screens/signup.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    Size screenSize = MediaQuery.of(context).size;
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Column(
          children: [
            Container(
              width: screenSize.width / 3.5,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(150),
                color: Colors.white,
              ),
              child: Image.asset("assets/images/stethoscope.png"),
            ),
            const Center(
                child: Text("BP YARD",
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 25))),
          ],
        ),
        const Text("Welcome!",
            style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 35)),
        // BoxShadowWidget(
        //     boxShadowChild: Container(
        //         width: screenSize.width - 50,
        //         height: screenSize.width / 3,
        //         child: Center(child: Text("Check Your Blood Pressure")))),
        SizedBox(
          height: screenSize.width / 2,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  SizedBox(
                      width: screenSize.width / 3.5,
                      child: ElevatedButton(
                          onPressed: () {
                            Navigator.of(context).pushReplacement(
                                MaterialPageRoute(
                                    builder: (_) => const SignUpPage()));
                          },
                          child: const Text("Signup",
                              style: TextStyle(fontWeight: FontWeight.bold)))),
                  SizedBox(
                      width: screenSize.width / 3.5,
                      child: ElevatedButton(
                          onPressed: () {
                            Navigator.of(context).pushReplacement(
                                MaterialPageRoute(
                                    builder: (_) => const LoginPage()));
                          },
                          child: const Text("Login",
                              style: TextStyle(fontWeight: FontWeight.bold)))),
                ],
              ),
              const Text(
                "OR",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                  width: screenSize.width - 100,
                  child: ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pushReplacement(MaterialPageRoute(
                            builder: (_) => const SetBloodPressure()));
                      },
                      child: const Text("Continue without Login",
                          style: TextStyle(fontWeight: FontWeight.bold)))),
            ],
          ),
        ),
      ],
    );
  }
}
