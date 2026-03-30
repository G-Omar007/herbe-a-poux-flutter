 import 'package:flutter/material.dart';
import 'screens/camera_screen.dart';

void main() {
  runApp(const HerbeAPoux());
}

class HerbeAPoux extends StatelessWidget {
  const HerbeAPoux({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Herbe à poux',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF4CAF50),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const CameraScreen(),
    );
  }
}
