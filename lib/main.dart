import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const FarmerPesticideApp());
}

class FarmerPesticideApp extends StatelessWidget {
  const FarmerPesticideApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Farmer Pesticide Tracker',
      theme: ThemeData(
        primarySwatch: Colors.green,
        useMaterial3: true,
      ),
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}