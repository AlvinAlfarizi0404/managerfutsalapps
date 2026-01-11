import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String _boxName = 'auth';

  /// WAJIB dipanggil di main()
  static Future<void> init() async {
    await Hive.openBox(_boxName);

    final box = Hive.box(_boxName);

    // USER DEFAULT (VALIDASI SEDERHANA)
    if (!box.containsKey('username')) {
      box.put('username', 'admin');
      box.put('password', 'admin123');
    }
  }

  /// LOGIN
  static Future<bool> login(String username, String password) async {
    final box = Hive.box(_boxName);

    final savedUsername = box.get('username');
    final savedPassword = box.get('password');

    if (username == savedUsername && password == savedPassword) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isLogin', true);
      await prefs.setString('username', username);
      return true;
    }
    return false;
  }

  /// CEK SESSION
  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('isLogin') ?? false;
  }

  /// LOGOUT
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
