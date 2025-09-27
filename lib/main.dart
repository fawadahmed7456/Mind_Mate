import 'package:flutter/material.dart';
import 'screens/welcome_screen.dart';

void main() {
  runApp(MindMateApp());
}

class MindMateApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MindMate',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: WelcomeScreen(),
    );
  }
}
