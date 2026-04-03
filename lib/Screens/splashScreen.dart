import 'dart:async';

import 'package:firstapp/Screens/onboardingScreen.dart';
import 'package:flutter/material.dart';

class splashScreen extends StatefulWidget {
  const splashScreen({super.key});

  @override
  State<splashScreen> createState() => _splashScreenState();
}

class _splashScreenState extends State<splashScreen> {
  @override
  void initState() {
    Timer(
      const Duration(seconds: 5),
      () {
        Navigator.pushReplacement(
          context, 
          MaterialPageRoute(builder: (context) => onboardingScreen()));
      }
    );
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Color.fromARGB(255, 18, 37, 83),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset("assets/arena_logo_1.png", height: 300,width: 300,),
            
            const SizedBox(height: 25),
            
            Text(
              "Let's get you back on the Arena.",
              style: TextStyle(
                color: Color.fromARGB(255, 46, 204, 113),
                fontSize: 18,
                fontWeight: FontWeight.bold,
                fontFamily: 'Montserrat'
              ),
            
            )
          ],
        ),
      ),
    );
  }
}