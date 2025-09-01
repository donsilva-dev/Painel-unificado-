import '../models/configuration_model.dart';

class ConfigurationService {
  static ConfigurationModel config = ConfigurationModel();

  static void salvar(ConfigurationModel novaConfig) {
    config = novaConfig;
  }

  static ConfigurationModel carregar() {
    return config;
  }
}
