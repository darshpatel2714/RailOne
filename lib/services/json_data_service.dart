import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;

class JSONDataService {
  const JSONDataService();

  Future<List<dynamic>> loadList(String assetPath) async {
    final jsonStr = await rootBundle.loadString(assetPath);
    final decoded = json.decode(jsonStr);
    if (decoded is List) return decoded;
    return [];
  }

  Future<Map<String, dynamic>> loadMap(String assetPath) async {
    final jsonStr = await rootBundle.loadString(assetPath);
    final decoded = json.decode(jsonStr);
    if (decoded is Map<String, dynamic>) return decoded;
    return <String, dynamic>{};
  }
}