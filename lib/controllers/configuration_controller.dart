import 'package:flutter/material.dart';
import '../models/configuration_model.dart';
import '../services/configuration_service.dart';

class ConfigurationController {
  final TextEditingController servidor = TextEditingController();
  final TextEditingController broker = TextEditingController();
  final TextEditingController porta = TextEditingController();
  final TextEditingController loja = TextEditingController();
  final TextEditingController tempo = TextEditingController();
  final TextEditingController tagCardapio = TextEditingController();
  final TextEditingController crossAxisCount = TextEditingController();
  final TextEditingController childAspectRatio = TextEditingController();
  final TextEditingController crossAxisSpacing = TextEditingController();
  final TextEditingController mainAxisSpacing = TextEditingController();

  bool operadorAtivo = false;
  bool montagemAtivo = false;

  Future<void> carregar() async {
    final config = ConfigurationService.carregar();
    servidor.text = config.servidor;
    broker.text = config.broker;
    porta.text = config.porta;
    loja.text = config.loja;
    tempo.text = config.tempo.toString();
    tagCardapio.text = config.tag;
    crossAxisCount.text = config.crossAxisCount.toString();
    childAspectRatio.text = config.childAspectRatio.toString();
    crossAxisSpacing.text = config.crossAxisSpacing.toString();
    mainAxisSpacing.text = config.mainAxisSpacing.toString();
    operadorAtivo = config.operadorAtivo;
    montagemAtivo = config.montagemAtivo;
  }

  ConfigurationModel salvar() {
    final model = ConfigurationModel(
      servidor: servidor.text,
      broker: broker.text,
      porta: porta.text,
      loja: loja.text,
      tempo: int.tryParse(tempo.text) ?? 1,
      tag: tagCardapio.text,
      crossAxisCount: int.tryParse(crossAxisCount.text) ?? 1,
      childAspectRatio: double.tryParse(childAspectRatio.text) ?? 1.0,
      crossAxisSpacing: double.tryParse(crossAxisSpacing.text) ?? 1.0,
      mainAxisSpacing: double.tryParse(mainAxisSpacing.text) ?? 1.0,
      operadorAtivo: operadorAtivo,
      montagemAtivo: montagemAtivo,
    );

    ConfigurationService.salvar(model);
    return model;
  }

  void dispose() {
    servidor.dispose();
    broker.dispose();
    porta.dispose();
    loja.dispose();
    tempo.dispose();
    tagCardapio.dispose();
    crossAxisCount.dispose();
    childAspectRatio.dispose();
    crossAxisSpacing.dispose();
    mainAxisSpacing.dispose();
  }
}
