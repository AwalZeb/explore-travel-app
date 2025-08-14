import 'dart:async';

import 'package:explore_travel_app/screens/explore_screen.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    Timer(Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomeScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Explore',
              style: TextTheme.of(
                context,
              ).titleLarge!.copyWith(color: Colors.white, fontSize: 48),
            ),
            Text(
              'Profile',
              style: TextTheme.of(
                context,
              ).titleLarge!.copyWith(color: Colors.white, fontSize: 48),
            ),
            Text(
              'Setting',
              style: TextTheme.of(
                context,
              ).titleLarge!.copyWith(color: Colors.white, fontSize: 48),
            ),
          ],
        ),
      ),
    );
  }
}
