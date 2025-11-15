import 'package:flutter/material.dart';

class ThemeTitle extends StatelessWidget {
  final Color color;
  const ThemeTitle({super.key, required this.color});

  @override
  Widget build(BuildContext context) {
    return Text(
      "¡Bienvenido!",
      style: TextStyle(
        fontSize: 38,
        fontWeight: FontWeight.bold,
        color: color,
        letterSpacing: 1.5,
        shadows: [
          Shadow(
            color: color.withOpacity(0.5),
            offset: const Offset(3, 3),
            blurRadius: 10,
          ),
        ],
      ),
    );
  }
}
