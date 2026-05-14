import 'package:shared_preferences/shared_preferences.dart';

/// Simple auth persistence backed by SharedPreferences.
/// Call [setLoggedIn] after a successful login.
/// Call [isLoggedIn] at startup to decide the initial route.
/// Call [logout] to clear the session.
class AuthService {
  AuthService._();

  static const String _key = 'is_logged_in';

  /// Persists the logged-in flag.
  static Future<void> setLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_key, true);
  }

  /// Returns true if the user has previously logged in.
  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_key) ?? false;
  }

  /// Clears the session — use this on logout.
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
