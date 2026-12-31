import 'package:flutter/material.dart';
import 'components/intro_screen.dart';
import 'components/splash.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TourMe',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: Builder(
        builder: (context) => SplashScreen(
          onContinue: () {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_) => const IntroScreen()),
            );
          },
        ),
      ),
    );
  }
}

