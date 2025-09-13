import 'package:flutter/material.dart';
import 'package:spotify_clone/homepage.dart';
import 'package:spotify_clone/signup.dart';
import 'package:spotify_clone/login.dart';
import 'package:spotify_clone/splashScreen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/home',
      routes: {
        '/signup': (context) => SignupPage(),
        '/login': (context) => LoginPage(),
        '/home': (context) => Homepage(),
      },
    );
  }
}
