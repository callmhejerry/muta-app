import 'package:shared_preferences/shared_preferences.dart';

class OnboardingViewModel {
  static bool isFirstTimeUser = true;

  static Future<void> setFirstTimeUser(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isFirstTimeUser', value);
    isFirstTimeUser = value;
  }

  static Future<bool> getFirstTimeUser() async {
    final prefs = await SharedPreferences.getInstance();

    final result = prefs.getBool('isFirstTimeUser') ?? true;
    isFirstTimeUser = result;
    return result;
  }
}
