import 'package:flutter/material.dart';

class CustomKeyboard extends StatefulWidget {
  const CustomKeyboard({super.key});

  @override
  State<CustomKeyboard> createState() => _CustomKeyboardState();
}

class _CustomKeyboardState extends State<CustomKeyboard> {
  String _displayText = ""; // texto mostrado no display

  void _onKeyTap(String value) {
    if (value == 'X') {
      setState(() {
        if (_displayText.isNotEmpty) {
          _displayText = _displayText.substring(0, _displayText.length - 1);
        }
      });
    } else if (value == 'ENTER') {
      Navigator.pop(context, _displayText);
    } else {
      setState(() {
        _displayText += value; // adiciona o número clicado
      });
    }
  }

  Widget _buildKey(String text) {
    return GestureDetector(
      onTap: () => _onKeyTap(text),
      child: Container(
        width: 60,
        height: 50,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: text == 'X' ? Colors.red : Colors.black,
        ),
        child: Center(
          child: Text(
            text,
            style: const TextStyle(color: Colors.white, fontSize: 15),
          ),
        ),
      ),
    );
  }

  Widget _buildRow(List<String> keys) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: keys
          .map(
            (key) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: _buildKey(key),
            ),
          )
          .toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 200,
          height: 50,
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black),
            borderRadius: BorderRadius.circular(8),
          ),
          alignment: Alignment.center,
          child: Text(
            _displayText,
            style: const TextStyle(fontSize: 20, color: Colors.black),
          ),
        ),
        _buildRow(['1', '2', '3']),
        const SizedBox(height: 8),
        _buildRow(['4', '5', '6']),
        const SizedBox(height: 8),
        _buildRow(['7', '8', '9']),
        const SizedBox(height: 8),
        _buildRow(['0', 'ENTER', 'X']),
      ],
    );
  }
}
