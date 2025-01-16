import 'dart:async';
import 'package:demo_project/screens/set_bp.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../widget/constants.dart';
import 'auth_services.dart';

class VerifyEmail extends StatefulWidget {
  const VerifyEmail({super.key});

  @override
  State<VerifyEmail> createState() => _VerifyEmailState();
}

class _VerifyEmailState extends State<VerifyEmail> {
  bool isVerified = false;
  String? errorMessage;
  Timer? timer;

  @override
  void initState() {
    super.initState();

    isVerified = Auth().currentUser!.emailVerified;
    if (!isVerified) {
      sendVerification();
      timer = Timer.periodic(
        const Duration(seconds: 3),
        (_) => checkEmailVerified(),
      ); // Timer.periodic
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  Future checkEmailVerified() async {
    await Auth().currentUser!.reload();
    setState(() {
      isVerified = Auth().currentUser!.emailVerified;
    });
    if (isVerified) timer?.cancel();
  }

  Future sendVerification() async {
    try {
      await Auth().currentUser!.sendEmailVerification();
    } on FirebaseAuthException catch (e) {
      setState(() {
        errorMessage = e.message;
        showAlertDialog(context, "Alert", '$errorMessage', true);
      });
    }
  }

  @override
  Widget build(BuildContext context) => isVerified
      ? const SetBloodPressure()
      : Scaffold(
          appBar: AppBar(
            title: const Text('Verify Email'),
          ),
          body: const Center(
            child: Column(
              children: [
                Text(
                    'You have been sent a link on your mail, click on the link to verify email'),
                SizedBox(
                  height: 30.0,
                  width: 30.0,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 3.0,
                  ),
                ),
              ],
            ),
          ),
        );
}
