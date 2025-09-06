import 'package:flutter/services.dart' show rootBundle;
import 'dart:convert';
import 'models.dart';

class SchemaLoader {
  static Future<AppSchema> loadFromAsset(String path) async {
    final raw = await rootBundle.loadString(path);
    final j = jsonDecode(raw) as Map<String, dynamic>;
    return AppSchema.fromJson(j);
  }
}
