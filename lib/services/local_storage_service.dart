import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static const String keyTransaction = 'transactions';

  static Future<void> saveData(List<String> data) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(keyTransaction, data);
  }

  static Future<List<String>> getData() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(keyTransaction) ?? [];
  }
}