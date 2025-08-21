import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class TodoStorage {
  static const String key = 'todo_list';

  static Future<void> saveTodoList(List list) async {
    final prefs = await SharedPreferences.getInstance();
    String encoded = jsonEncode(list);
    await prefs.setString(key, encoded);
  }

  static Future<List> loadTodoList() async {
    final prefs = await SharedPreferences.getInstance();
    String? encoded = prefs.getString(key);
    if (encoded == null) return [];
    return jsonDecode(encoded);
  }
}