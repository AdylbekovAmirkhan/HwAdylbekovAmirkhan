import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:hw1/auth/ui/page/splash_page.dart';
import 'package:hw1/core/di/injection.dart';
import 'package:hw1/core/di/services/firebase_push_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await configureDependencies();
  await getIt<FirebasePushService>().init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashPage(),
    );
  }
}
