import 'dart:convert';
import 'package:flutter/services.dart';

class ConfigService {
  final bool fullscreen;

  ConfigService({required this.fullscreen});

  static Future<ConfigService> load() async {
    final String response = await rootBundle.loadString(
      'assets/config/config.json',
    );
    final data = json.decode(response);
    return ConfigService(fullscreen: data['fullscreen'] ?? false);
  }
}
