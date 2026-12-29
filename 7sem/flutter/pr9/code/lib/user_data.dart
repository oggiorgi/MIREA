import 'package:shared_preferences/shared_preferences.dart';

class UserData {
  static String name = 'Иванов Иван Иванович';
  static String email = 'test123@mail.ru';

  static Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    name = prefs.getString('current_name') ?? 'Иванов Иван Иванович';
    email = prefs.getString('current_email') ?? 'test123@mail.ru';
  }

  static Future<void> register(String newEmail, String newName) async {
    email = newEmail;
    if (newName.isNotEmpty) {
      name = newName;
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_$email', name);
    await prefs.setString('current_email', email);
    await prefs.setString('current_name', name);
  }

  static Future<bool> login(String enteredEmail) async {
    final prefs = await SharedPreferences.getInstance();
    if (enteredEmail == 'test123@mail.ru' ||
        prefs.containsKey('user_$enteredEmail')) {
      email = enteredEmail;
      name = prefs.getString('user_$enteredEmail') ?? 'Иванов Иван Иванович';
      await prefs.setString('current_email', email);
      await prefs.setString('current_name', name);
      return true;
    }
    return false;
  }
}
