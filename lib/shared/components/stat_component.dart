import 'package:flutter/material.dart';

class Stat extends StatelessWidget {
  final String title;
  final String sub;
  const Stat({required this.title, required this.sub});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
        const SizedBox(height: 4),
        Text(sub, style: const TextStyle(fontSize: 12, color: Color(0xFF8A8A8A))),
      ],
    );
  }
}
