// widgets/theme_switch_button.dart
import 'package:flutter/material.dart';

// Versión ultra-compacta
class ThemeSwitchButton extends StatelessWidget {
  final VoidCallback onPressed;
  final Color buttonColor;

  const ThemeSwitchButton({
    super.key,
    required this.onPressed,
    required this.buttonColor,
  });

  @override
  Widget build(BuildContext context) {
    final bool isWhite =
        buttonColor == Colors.white || buttonColor.value == 0xFFFFFFFF;
    final Color textColor = isWhite ? Colors.black : Colors.white;

    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(Icons.auto_awesome, size: 32, color: textColor),
      label: const Text(
        "Cambiar Tema",
        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: buttonColor,
        foregroundColor: textColor,
        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 22),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(40)),
        elevation: 20,
        shadowColor: buttonColor.withOpacity(0.7),
      ),
    );
  }
}
