import 'package:flutter/material.dart';

class Tab extends StatelessWidget {
  final bool active;
  final String text;
  const Tab({required this.active, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: active ? Colors.black : const Color(0xFFE0E0E0),
            width: 2,
          ),
        ),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(fontWeight: FontWeight.w900, color: active ? Colors.black : const Color(0xFF8A8A8A)),
      ),
    );
  }
}
