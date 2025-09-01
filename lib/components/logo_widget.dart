import 'dart:io';
import 'package:flutter/material.dart';

class LogoWidget extends StatelessWidget {
  final String path;

  const LogoWidget({
    super.key,
    this.path = 'C:/Users/pictures/logo.png',
    // ou "C:/meu_app/imagens/logo.png" no Windows
  });

  @override
  Widget build(BuildContext context) {
    final File logoFile = File(path);

    return logoFile.existsSync()
        ? Image.file(logoFile, fit: BoxFit.cover, width: 120, height: 100)
        : Image.asset(
            'assets/image/no_image.png',
            fit: BoxFit.cover,
            width: 250,
            height: 100,
          );
  }
}
