import 'dart:async';
import 'package:flutter/material.dart';
import 'package:aplikasi/main.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(
      const Duration(seconds: 5),
      () => Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (BuildContext context) => const MyHomePage(title: 'Home Page'),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Pusat Aktivitas Harian',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            CircleAvatar(
              radius: 50,
              backgroundImage: const AssetImage('assets/images/profile.jpg'),
              onBackgroundImageError: (_, __) {},
            ),
            const SizedBox(height: 20),
            const Text('NIM: 15-2019-097'),
            const SizedBox(height: 10),
            const Text('Nama: Dhafa Ferdhiansyah'),
          ],
        ),
      ),
    );
  }
}