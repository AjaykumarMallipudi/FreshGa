import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/otp_screen.dart';
import 'screens/profile_screen.dart';

void main() {
  runApp(const FreshGoApp());
}

class FreshGoApp extends StatelessWidget {
  const FreshGoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FreshGa',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF436853), // your FreshGo green
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => HomeScreen(),
        // '/onboarding': (context) => const OnboardingScreen(),
        //'/login': (context) => const LoginScreen(),
        // '/otp': (context) => const OTPScreen(),
        '/home': (context) => HomeScreen(),
        '/profile': (context) => const ProfileScreen(),
      },
    );
  }
}
