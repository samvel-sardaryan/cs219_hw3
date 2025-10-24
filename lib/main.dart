import 'package:flutter/material.dart';
import 'screens/grade_calculator_screen.dart';

void main() {
  runApp(const GradeApp());
}

class GradeApp extends StatelessWidget {
  const GradeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Grade Calculator',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        useMaterial3: true,
      ),
      home: const GradeCalculatorScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
