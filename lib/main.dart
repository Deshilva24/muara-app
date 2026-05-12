import 'package:flutter/material.dart';
import 'screens/home_screen.dart'; 

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MUARA',
      theme: ThemeData(
        primaryColor: const Color(0xFF1A568C),
        useMaterial3: true,
      ),
      home: const MainNavigation(), 
    );
  }
}