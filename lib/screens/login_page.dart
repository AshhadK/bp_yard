import 'dart:async';
import 'package:demo_project/screens/signup.dart';
import 'package:demo_project/widget/my_scaffold_widget.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../services/auth_services.dart';
import '../widget/constants.dart';
import '../widget/custom_button.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String? errorMessage;
  final TextEditingController _controllerEmail = TextEditingController();
  final TextEditingController _controllerPassword = TextEditingController();

  Future<void> signInWithEmailAndPassword() async {
    try {
      await Auth().signInWithEmailAndPassword(
          email: _controllerEmail.text, password: _controllerPassword.text);
      setState(() {
        _loginFormLoading = true;
        Timer(
          const Duration(seconds: 2),
          () => setState(() {
            _loginFormLoading = false;
          }),
        );
      });
    } on FirebaseAuthException catch (e) {
      setState(() {
        errorMessage = e.message;
        showAlertDialog(context, "Alert", '$errorMessage', true);
      });
    }
  }

  Future<void> createUserViaGoogle(context) async {
    await Auth().signInWithGoogle(context);
  }

  bool _loginFormLoading = false;

  late FocusNode _emailFocusNode, _passwordFocusNode;

  @override
  void initState() {
    _emailFocusNode = FocusNode();
    _passwordFocusNode = FocusNode();
    super.initState();
  }

  @override
  void dispose() {
    _emailFocusNode = FocusNode();
    _passwordFocusNode = FocusNode();
    super.dispose();
  }

  void _submitForm() async {
    signInWithEmailAndPassword();
  }

  @override
  Widget build(BuildContext context) {
    Size screenSize = MediaQuery.of(context).size;
    Orientation orientation = MediaQuery.of(context).orientation;
    return MyScaffold(
        title: "SignIn",
        body: SingleChildScrollView(
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 18),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Column(
                  children: [
                    const SizedBox(
                      height: 20,
                    ),
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(150),
                        border:
                            Border.all(color: Colors.deepPurple, width: 2.0),
                        color: Colors.white,
                      ),
                      child: Image.asset("assets/images/stethoscope.png"),
                    ),
                    const SizedBox(
                      width: 10,
                      height: 20,
                    ),
                    const Text(
                      "Hello There",
                      style: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.w600,
                          fontSize: 18),
                    ),
                    const Text(
                      "Welcome Back to Jooble",
                      style: TextStyle(
                          color: Colors.grey,
                          fontSize: 18,
                          fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
                SizedBox(
                    height: screenSize.height / 3.5,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            TextField(
                              controller: _controllerEmail,
                              focusNode: _emailFocusNode,
                              onSubmitted: (value) {
                                _passwordFocusNode.requestFocus();
                              },
                              textInputAction: TextInputAction.next,
                              decoration: InputDecoration(
                                  prefixIcon: const Icon(Icons.people),
                                  border: const UnderlineInputBorder(),
                                  labelText: "Email Address".toUpperCase(),
                                  labelStyle: const TextStyle(fontSize: 12)),
                            ),
                            TextField(
                              textInputAction: TextInputAction.done,
                              controller: _controllerPassword,
                              focusNode: _passwordFocusNode,
                              onSubmitted: (value) {
                                _passwordFocusNode.unfocus();
                                _submitForm();
                              },
                              obscureText: true,
                              decoration: InputDecoration(
                                  border: const UnderlineInputBorder(),
                                  prefixIcon: const Icon(Icons.lock),
                                  labelText: "Password".toUpperCase(),
                                  labelStyle: const TextStyle(fontSize: 12)),
                            ),
                          ],
                        ),
                      ],
                    )),
                SizedBox(
                    height: screenSize.height / 3,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Container(
                          margin: const EdgeInsets.symmetric(vertical: 16),
                          height: orientation == Orientation.portrait
                              ? screenSize.height / 18
                              : screenSize.height / 8,
                          child: CustomButton(
                            isLoading: _loginFormLoading,
                            color: Colors.deepPurple,
                            text: "Sign In",
                            onPressed: () {
                              setState(() {
                                _submitForm();
                              });
                            },
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              "Don't have an account?",
                              style: TextStyle(
                                  color: Colors.grey,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16),
                            ),
                            GestureDetector(
                              onTap: () => {
                                Navigator.of(context).pushReplacement(
                                    MaterialPageRoute(
                                        builder: (_) => const SignUpPage()))
                              },
                              child: const Text(
                                " Sign Up",
                                style: TextStyle(
                                    color: Colors.deepPurple,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16),
                              ),
                            ),
                          ],
                        ),
                        const Text(
                          "OR",
                          style: TextStyle(fontSize: 18.0),
                        ),
                        InkWell(
                          onTap: () {
                            createUserViaGoogle(context);
                          },
                          child: Container(
                            height: screenSize.height / 16,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(
                                    color: Colors.deepPurple, width: 2.0)),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width: 35,
                                  height: 35,
                                  child:
                                      Image.asset("assets/images/g-logo.png"),
                                ),
                                const SizedBox(width: 20, height: 10),
                                const Text(
                                  "Sign In with Google",
                                  style: TextStyle(
                                    color: Colors.deepPurple,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    )),
              ],
            ),
          ),
        ));
  }
}
