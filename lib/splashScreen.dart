import 'package:flutter/material.dart';
import 'package:spotify_clone/homepage.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Homepage()),
      );
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Color(0xff191414),
        height: double.maxFinite,
        width: double.maxFinite,
        child: Center(
          child: Image.asset(
            "assets/spotify_logo.png",
            height: 150,
            width: 150,
          ),
        ),
      ),
    );
  }
}