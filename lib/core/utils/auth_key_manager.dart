import 'package:shared_preferences/shared_preferences.dart';

class AuthKeyManager {
  String? _authKey;
  String? get authKey => _authKey;
  String? _refreshKey;
  String? get refreshKey => _refreshKey;

  final String _accessTokenCacheKey = 'access-token';
  final String _refreshTokenCacheKey = 'refresh';

  Future<void> setAuthKey(String authKey) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_accessTokenCacheKey, authKey);
    _authKey = authKey;
  }

  void setRefreshKey(String refreshKey) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_refreshTokenCacheKey, refreshKey);
  }

  Future<String?> loadAuthKey() async {
    if (_authKey != null) return _authKey;
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    _authKey = prefs.getString(_accessTokenCacheKey);
    return _authKey;
  }

  Future<String?> loadRefreshKey() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    _refreshKey = prefs.getString(_refreshTokenCacheKey);
    return _refreshKey;
  }
}
