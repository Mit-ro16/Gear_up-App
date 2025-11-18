import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefs {
  
  static const _tokenKey = 'jwt_token';
  static const _refreshKey = 'refresh_token';
  static const _roleKey = 'user_role';
  static const _factoryIdKey = 'factory_id';

  

  static Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
  }

  static Future<void> saveRefreshToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_refreshKey, token);
  }

  static Future<void> saveRole(String role) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_roleKey, role);
  }

  static Future<void> saveFactoryId(int factoryId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_factoryIdKey, factoryId);
  }

  

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  static Future<String?> getRefreshToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_refreshKey);
  }

  static Future<String?> getRole() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_roleKey);
  }

  static Future<int?> getFactoryId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_factoryIdKey);
  }

  

  static Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  static Future<void> clearFactoryId() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_factoryIdKey);
  }

  static Future<void> clearTokens() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
    await prefs.remove(_refreshKey);
  }
}
