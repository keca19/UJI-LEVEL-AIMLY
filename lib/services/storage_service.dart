import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {

  static Future<void> saveTasks(
      List<Map<String, dynamic>> tasks) async {

    final prefs =
        await SharedPreferences.getInstance();

    prefs.setString(
      "tasks",
      jsonEncode(tasks),
    );
  }

  static Future<List<Map<String, dynamic>>>
      loadTasks() async {

    final prefs =
        await SharedPreferences.getInstance();

    String? data =
        prefs.getString("tasks");

    if (data == null) return [];

    List decoded =
        jsonDecode(data);

    return decoded
        .map(
          (e) =>
              Map<String, dynamic>.from(e),
        )
        .toList();
  }

  static Future<void> saveCompletedTasks(
      List<Map<String, dynamic>>
          completedTasks) async {

    final prefs =
        await SharedPreferences.getInstance();

    prefs.setString(
      "completedTasks",
      jsonEncode(completedTasks),
    );
  }

  static Future<List<Map<String, dynamic>>>
      loadCompletedTasks() async {

    final prefs =
        await SharedPreferences.getInstance();

    String? data =
        prefs.getString(
            "completedTasks");

    if (data == null) return [];

    List decoded =
        jsonDecode(data);

    return decoded
        .map(
          (e) =>
              Map<String, dynamic>.from(e),
        )
        .toList();
  }
}