import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class CallStorage {
  static const _key = 'last_call_data';

  static Future<void> saveCall(Map<String, dynamic> callData) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode(callData));
  }

  static Future<Map<String, dynamic>?> getSavedCall() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStr = prefs.getString(_key);
    if (jsonStr == null) return null;
    return jsonDecode(jsonStr) as Map<String, dynamic>;
  }

  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
