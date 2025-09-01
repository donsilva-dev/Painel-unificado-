import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomFormFild extends StatelessWidget {
  final bool? isDense;
  final String label;
  final String? hintText; // texto de dica
  final IconData icon;
  final Color? iconColor;
  final Color? labelColor;
  final double iconSize;
  final double fontSize; // tamanho do texto digitado
  final double labelFontSize; // tamanho da label
  final String? initialValue; // valor inicial
  final bool? readOnly;
  final TextEditingController? controller;
  final List<TextInputFormatter>? inputFormatters;

  const CustomFormFild({
    super.key,
    this.inputFormatters,
    this.hintText,
    this.readOnly = false,
    this.initialValue,
    this.labelColor = Colors.black,
    this.fontSize = 14, // padrão
    this.labelFontSize = 12, // padrão
    this.iconColor = Colors.black,
    this.iconSize = 14,
    this.controller,
    this.isDense,
    required this.label,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      initialValue: initialValue,
      readOnly: readOnly!,
      style: TextStyle(fontSize: fontSize), // tamanho do texto digitado
      inputFormatters: inputFormatters,
      decoration: InputDecoration(
        hintText: hintText,
        labelText: label,
        labelStyle: TextStyle(
          fontSize: labelFontSize,
          color: labelColor,
        ), // tamanho da label
        prefixIcon: Icon(icon, size: iconSize, color: iconColor),
        isDense: true,

        // quando não está focado
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey, width: 1.5),
        ),

        // quando esta focado
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.black, width: 2),
        ),
      ),
    );
  }
}
