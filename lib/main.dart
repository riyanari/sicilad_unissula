import 'package:flutter/material.dart';
import 'package:sicilad_unissula/pages/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Login System',
      theme: ThemeData(
        primaryColor: Color(0xFF069240),
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Poppins',
      ),
      home: LoginScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}