import 'package:flutter/material.dart';
import 'package:project1/pages/splash_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // theme: ThemeData(textTheme: GoogleFonts.alfaSlabOneTextTheme()),
      home: SplashScreen(),
    );
  }
}
