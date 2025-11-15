import 'package:flutter/material.dart';

class CounterText extends StatelessWidget {
  final int count;
  const CounterText({super.key, required this.count});

  @override
  Widget build(BuildContext context) {
    return Text(
      "Temas cambiados: $count",
      style: const TextStyle(
        fontSize: 20,
        color: Colors.black54,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
