import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class StatusCard extends StatelessWidget {
  final String label;
  final Color color;

  const StatusCard({required this.label, required this.color, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: color,
      height: 100,
      child: Center(
        child: Text(
          label.tr(),
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
