import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  AuthService(this._preferences);

  static const requiredPassword = '123230124';
  static const _sessionUsernameKey = 'current_username';
  static const _legacyUsernameKey = 'account_username';
  static const _legacySessionKey = 'is_logged_in';

  final SharedPreferences _preferences;

  String? get username {
    final currentUsername = _preferences.getString(_sessionUsernameKey);
    if (currentUsername != null && currentUsername.isNotEmpty) {
      return currentUsername;
    }

    final legacyLoggedIn = _preferences.getBool(_legacySessionKey) ?? false;
    if (legacyLoggedIn) {
      return _preferences.getString(_legacyUsernameKey);
    }

    return null;
  }

  bool get isLoggedIn => username != null;

  Future<String?> register({
    required String username,
    required String password,
  }) async {
    final cleanUsername = username.trim();
    if (cleanUsername.isEmpty) {
      return 'Username wajib diisi.';
    }
    if (password != requiredPassword) {
      return 'Password wajib menggunakan NIM.';
    }

    await _saveSession(cleanUsername);
    return null;
  }

  Future<bool> login({
    required String username,
    required String password,
  }) async {
    final cleanUsername = username.trim();
    if (cleanUsername.isEmpty || password != requiredPassword) {
      return false;
    }

    await _saveSession(cleanUsername);
    return true;
  }

  Future<void> logout() async {
    await _preferences.remove(_sessionUsernameKey);
    await _preferences.remove(_legacySessionKey);
  }

  Future<void> _saveSession(String username) async {
    await _preferences.setString(_sessionUsernameKey, username);
    await _preferences.remove(_legacySessionKey);
  }
}
