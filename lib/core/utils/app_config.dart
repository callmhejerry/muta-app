import 'package:shared_preferences/shared_preferences.dart';

enum UserType { user, coach }

abstract class AppConfig {
  static const String baseUrl = "https://muta-app-backend-spbz.onrender.com";

  static UserType userType = UserType.user;
  static const _userTypeKey = 'User-Type';

  static Future<void> setUserType(UserType userType) async {
    AppConfig.userType = userType;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userTypeKey, userType.name);
  }

  static Future<UserType> getUserType() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      final result = prefs.getString(_userTypeKey);
      if (result == null) {
        userType = UserType.user;
        return userType;
      } else {
        userType = switch (result) {
          'user' => UserType.user,
          'coach' => UserType.coach,
          _ => UserType.user,
        };
        return userType;
      }
    } catch (e) {
      userType = UserType.user;
      return userType;
    }
  }
}
