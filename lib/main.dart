import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

import 'services/notification_service.dart'; 

void main() async {
 
  WidgetsFlutterBinding.ensureInitialized();

 
  await NotificationService.init();

  runApp(const AimlyApp());
}

class AimlyApp extends StatelessWidget {
  const AimlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Poppins',
        scaffoldBackgroundColor: const Color(0xFFF7F3EF),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF8B5E3C),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF7F3EF),
          elevation: 0,
        ),
      ),
      home: const SplashScreen(),
    );
  }
}