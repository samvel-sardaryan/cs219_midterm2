import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:homework_tracker_app/models/homework.dart';

class HomeworkRepository {
  static const _kKey = 'homeworks_v1';
  final SharedPreferences _prefs;

  HomeworkRepository(this._prefs);

  Future<List<Homework>> loadHomeworks() async {
    final raw = _prefs.getString(_kKey);
    if (raw == null || raw.isEmpty) return [];
    try {
      final List<dynamic> arr = jsonDecode(raw);
      return arr.map((e) => Homework.fromJson(e as Map<String, dynamic>)).toList();
    } catch (e) {
      return [];
    }
  }

  Future<void> saveHomeworks(List<Homework> list) async {
    final raw = jsonEncode(list.map((e) => e.toJson()).toList());
    await _prefs.setString(_kKey, raw);
  }
}