import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@lazySingleton
class LocalStorageService {
  const LocalStorageService({required this.prefs});

  final SharedPreferences prefs;

  static const String _onboardingKey = 'is_onboarding_completed';
  static const String _authKey = 'is_authorized';

  bool get isOnboardingCompleted => prefs.getBool(_onboardingKey) ?? false;

  Future<void> setOnboardingCompleted() async {
    await prefs.setBool(_onboardingKey, true);
  }

  bool get isAuthorized => prefs.getBool(_authKey) ?? false;

  Future<void> setAuthorized(bool value) async {
    await prefs.setBool(_authKey, value);
  }
}
