import 'dart:convert';

import 'package:muta_app/user_app/features/user_profile/domain/entities/user_entity.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserLocalDatasource {
  static const String _userKey = 'cached_user';

  Future<void> saveUser(UserEntity user) async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = jsonEncode(user.toJson());
    await prefs.setString(_userKey, userJson);
  }

  Future<UserEntity?> getUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userString = prefs.getString(_userKey);
    if (userString == null) return null;

    try {
      final Map<String, dynamic> userMap = jsonDecode(userString);
      return UserEntity.fromJson(userMap);
    } catch (e) {
      // Handle parsing errors, optionally clear corrupted data
      return null;
    }
  }

  Future<void> deleteUser() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userKey);
  }
}
