import 'package:flutter/material.dart';
import 'package:hw1/auth/ui/page/auth_page.dart';
import 'package:hw1/auth/ui/page/onboarding_page.dart';
import 'package:hw1/core/di/injection.dart';
import 'package:hw1/core/di/services/local_storage_service.dart';
import 'package:hw1/news/main_screen.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _checkNavigation();
  }

  void _checkNavigation() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final storage = getIt<LocalStorageService>();

      if (!storage.isOnboardingCompleted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const OnboardingPage()),
        );
      } else if (storage.isAuthorized) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const MainScreen()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const AuthPage()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: CircularProgressIndicator(color: Color(0xFF1A1A1A)),
      ),
    );
  }
}
