import 'package:shared_preferences/shared_preferences.dart';

class OnboardingLocalDataSource {
  static const String key = "onboarding_completed";

  Future<bool> isCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(key) ?? false;
  }

  Future<void> completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(key, true);
  }
}
