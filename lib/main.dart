import 'package:flutter/material.dart';

import 'screens/home_screen.dart';

void main() {
  runApp(const IstanbulStudentGuideApp());
}

class IstanbulStudentGuideApp extends StatelessWidget {
  const IstanbulStudentGuideApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Istanbul Ogrenci Rehberi',
      theme: ThemeData(
        // Uygulamanin genel renklerini burada belirliyoruz.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
