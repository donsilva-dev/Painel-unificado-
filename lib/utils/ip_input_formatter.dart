import 'package:flutter/services.dart';

class IpInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // Só permite números e pontos
    final text = newValue.text;
    final regex = RegExp(r'^[0-9.]*$');

    if (regex.hasMatch(text)) {
      return newValue;
    }
    return oldValue;
  }
}
