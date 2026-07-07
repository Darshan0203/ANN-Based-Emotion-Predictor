import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MindPlusApp());
}

class MindPlusApp extends StatelessWidget {
  const MindPlusApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Intus',
      theme: ThemeData.dark(),
      home: const HomeScreen(),
    );
  }
}
