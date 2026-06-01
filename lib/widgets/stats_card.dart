import 'package:flutter/material.dart';

class StatsCard extends StatelessWidget {
  final String value;
  final String title;

  const StatsCard({super.key, required this.value, required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        Text(title, style: const TextStyle(color: Colors.white70)),
      ],
    );
  }
}
