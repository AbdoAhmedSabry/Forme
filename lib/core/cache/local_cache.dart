import 'dart:convert';

import 'package:hive_ce_flutter/hive_flutter.dart';

class LocalCache {
  static Box get box => Hive.box('cache');

  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox('cache');
  }

  static Future<void> save(String key, Object value) => box.put(key, jsonEncode(value));

  static Object? read(String key) {
    final text = box.get(key);
    return text == null ? null : jsonDecode(text);
  }

  static List<Map<String, dynamic>> readList(String key) =>
      List<Map<String, dynamic>>.from(read(key) as List? ?? []);

  static Future<void> clear() => box.clear();
}
