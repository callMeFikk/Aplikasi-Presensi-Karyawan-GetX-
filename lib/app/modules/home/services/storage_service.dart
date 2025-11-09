import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static late SharedPreferences _prefs;

  // Initialize SharedPreferences
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Check if first time open
  static bool isFirstTime() {
    return _prefs.getBool('first_time') ?? true;
  }

  // Set first time to false
  static Future<void> setNotFirstTime() async {
    await _prefs.setBool('first_time', false);
  }

  // Check if user is logged in
  static bool isLoggedIn() {
    return _prefs.getBool('is_logged_in') ?? false;
  }

  // Set login status
  static Future<void> setLoggedIn(bool value) async {
    await _prefs.setBool('is_logged_in', value);
  }

  // Save user token (optional)
  static Future<void> saveToken(String token) async {
    await _prefs.setString('token', token);
  }

  // Get user token
  static String? getToken() {
    return _prefs.getString('token');
  }

  // Clear all data (untuk logout)
  static Future<void> clearAll() async {
    await _prefs.clear();
  }
}
