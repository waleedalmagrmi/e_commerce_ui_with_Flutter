// ignore_for_file: file_names

import 'package:e_commerce_ui/HomePage.dart';
import 'package:flutter/material.dart';

class SplashScreenDispose extends StatefulWidget {
  const SplashScreenDispose({super.key});

  @override
  State<SplashScreenDispose> createState() => _SplashScreenDisposeState();
}

class _SplashScreenDisposeState extends State<SplashScreenDispose> {
  @override
  void initState() {
    Future.delayed(const Duration(seconds: 3), () {
      // Navigator.pushReplacement(
      //     context, MaterialPageRoute(builder: (context) => const HomePage()));
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
