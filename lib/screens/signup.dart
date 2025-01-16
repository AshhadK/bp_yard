import 'dart:async';
import 'package:demo_project/screens/login_page.dart';
import 'package:demo_project/widget/my_scaffold_widget.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../services/auth_services.dart';
import '../widget/constants.dart';
import '../widget/custom_button.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  bool _passwordVisible = false;
  bool _reEnterPasswordVisible = false;
  String? errorMessage;
  final TextEditingController _controllerEmail = TextEditingController();
  final TextEditingController _controllerPassword = TextEditingController();
  final TextEditingController _controllerReEnterPassword =
      TextEditingController();

  Future<void> createUserWithEmailAndPassword() async {
    try {
      await Auth().createUserWithEmailAndPassword(
          email: _controllerEmail.text, password: _password);
      setState(() {
        _loginFormLoading = true;
        Timer(
          const Duration(seconds: 2),
          () => setState(() {
            _loginFormLoading = false;
            Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => const LoginPage()));
          }),
        );
      });
    } on FirebaseAuthException catch (e) {
      setState(() {
        errorMessage = e.message;
        if (_password != _reEnterPassword) {
          showAlertDialog(context, "Alert", "Passwords Do not Match", true);
        } else {
          showAlertDialog(context, "Alert", '$errorMessage', true);
        }
      });
    }
  }

  Future<void> createUserViaGoogle(context) async {
    await Auth().signInWithGoogle(context);
  }

  bool _loginFormLoading = false;
  String _password = "";
  String _reEnterPassword = "";
  late FocusNode _emailFocusNode, _passwordFocusNode, _reEnterPasswordFocusNode;

  @override
  void initState() {
    _emailFocusNode = FocusNode();
    _passwordFocusNode = FocusNode();
    _reEnterPasswordFocusNode = FocusNode();
    super.initState();
  }

  @override
  void dispose() {
    _emailFocusNode = FocusNode();
    _passwordFocusNode = FocusNode();
    _reEnterPasswordFocusNode = FocusNode();
    super.dispose();
  }

  void _submitForm() async {
    createUserWithEmailAndPassword();
  }

  @override
  Widget build(BuildContext context) {
    Size screenSize = MediaQuery.of(context).size;
    Orientation orientation = MediaQuery.of(context).orientation;
    return MyScaffold(
        title: "Sign Up",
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
                      "Welcome to Jooble",
                      style: TextStyle(
                          color: Colors.grey,
                          fontSize: 18,
                          fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
                SizedBox(
                    height: screenSize.height / 2.4,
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
                              textInputAction: TextInputAction.next,
                              controller: _controllerPassword,
                              focusNode: _passwordFocusNode,
                              onSubmitted: (value) {
                                _reEnterPasswordFocusNode.requestFocus();
                              },
                              onChanged: (value) {
                                _password = value;
                              },
                              obscureText: !_passwordVisible,
                              decoration: InputDecoration(
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                      // Based on passwordVisible state choose the icon
                                      _passwordVisible
                                          ? Icons.visibility
                                          : Icons.visibility_off,
                                    ),
                                    onPressed: () {
                                      // Update the state i.e. toogle the state of passwordVisible variable
                                      setState(() {
                                        _passwordVisible = !_passwordVisible;
                                      });
                                    },
                                  ),
                                  border: const UnderlineInputBorder(),
                                  prefixIcon: const Icon(Icons.lock),
                                  labelText: "Password".toUpperCase(),
                                  labelStyle: const TextStyle(fontSize: 12)),
                            ),
                            TextField(
                              controller: _controllerReEnterPassword,
                              textInputAction: TextInputAction.done,
                              onChanged: (value) {
                                _reEnterPassword = value;
                              },
                              focusNode: _reEnterPasswordFocusNode,
                              onSubmitted: (value) {
                                _reEnterPasswordFocusNode.unfocus();
                                _submitForm();
                              },
                              obscureText: !_reEnterPasswordVisible,
                              decoration: InputDecoration(
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                      // Based on passwordVisible state choose the icon
                                      _reEnterPasswordVisible
                                          ? Icons.visibility
                                          : Icons.visibility_off,
                                    ),
                                    onPressed: () {
                                      // Update the state i.e. toogle the state of passwordVisible variable
                                      setState(() {
                                        _reEnterPasswordVisible =
                                            !_reEnterPasswordVisible;
                                      });
                                    },
                                  ),
                                  border: const UnderlineInputBorder(),
                                  prefixIcon: const Icon(Icons.lock),
                                  labelText: "Re-Enter Password".toUpperCase(),
                                  labelStyle: const TextStyle(fontSize: 12)),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Container(
                              margin: const EdgeInsets.symmetric(vertical: 16),
                              height: orientation == Orientation.portrait
                                  ? screenSize.height / 18
                                  : screenSize.height / 8,
                              child: CustomButton(
                                isLoading: _loginFormLoading,
                                color: Colors.deepPurple,
                                text: "Sign Up",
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
                                  "Already have an account?",
                                  style: TextStyle(
                                      color: Colors.grey,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16),
                                ),
                                GestureDetector(
                                  onTap: () => {
                                    Navigator.of(context).pushReplacement(
                                        MaterialPageRoute(
                                            builder: (_) => const LoginPage()))
                                  },
                                  child: const Text(
                                    " Sign In",
                                    style: TextStyle(
                                        color: Colors.deepPurple,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    )),
                SizedBox(
                    height: screenSize.height / 6,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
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
