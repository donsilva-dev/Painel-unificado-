import 'dart:convert';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ConfigurationModel {
  String servidor;
  String broker;
  String porta;
  String loja;
  int tempo;
  String tag;
  int crossAxisCount;
  double childAspectRatio;
  double crossAxisSpacing;
  double mainAxisSpacing;
  bool operadorAtivo;
  bool montagemAtivo;
  bool fullscreen;
  Color preparoContainerColor;

  ConfigurationModel({
    this.servidor = '',
    this.broker = '',
    this.porta = '',
    this.loja = '',
    this.tempo = 1,
    this.tag = '',
    this.crossAxisCount = 1,
    this.childAspectRatio = 1.0,
    this.crossAxisSpacing = 1.0,
    this.mainAxisSpacing = 1.0,
    this.operadorAtivo = false,
    this.montagemAtivo = false,
    this.fullscreen = false,
    this.preparoContainerColor = Colors.grey,
  });

  Map<String, dynamic> toMap() => {
    'servidor': servidor,
    'broker': broker,
    'porta': porta,
    'loja': loja,
    'tempo': tempo,
    'tag': tag,
    'crossAxisCount': crossAxisCount,
    'childAspectRatio': childAspectRatio,
    'crossAxisSpacing': crossAxisSpacing,
    'mainAxisSpacing': mainAxisSpacing,
    'operadorAtivo': operadorAtivo,
    'montagemAtivo': montagemAtivo,
  };

  factory ConfigurationModel.fromMap(Map<String, dynamic> map) =>
      ConfigurationModel(
        servidor: map['servidor'] ?? '',
        broker: map['broker'] ?? '',
        porta: map['porta'] ?? '',
        loja: map['loja'] ?? '',
        tempo: map['tempo'] ?? 1,
        tag: map['tag'] ?? '',
        crossAxisCount: (map['crossAxisCount'] ?? 1) as int,
        childAspectRatio: (map['childAspectRatio'] ?? 1.0).toDouble(),
        crossAxisSpacing: (map['crossAxisSpacing'] ?? 1.0).toDouble(),
        mainAxisSpacing: (map['mainAxisSpacing'] ?? 1.0).toDouble(),
        operadorAtivo: map['operadorAtivo'] ?? false,
        montagemAtivo: map['montagemAtivo'] ?? false,
      );

  // Carregar JSON do assets
  static Future<ConfigurationModel?> carregar() async {
    try {
      final jsonString = await rootBundle.loadString(
        'assets/config/config.json',
      );
      final data = json.decode(jsonString);
      return ConfigurationModel.fromMap(data);
    } catch (e) {
      print('Erro ao carregar config: $e');
      return null;
    }
  }
}
