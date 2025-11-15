import 'package:flutter/material.dart';

class AppTheme {
  final String logoPath;
  final Color primaryColor;
  final Color backgroundColor;
  final Color accentColor;
  final String name;

  AppTheme({
    required this.logoPath,
    required this.primaryColor,
    required this.backgroundColor,
    required this.accentColor,
    required this.name,
  });
}

// Temas oficiales de Yaqbit (oscuros, elegantes y profesionales)
final List<AppTheme> appThemes = [
  AppTheme(
    name: "Yaqbit Celeste",
    logoPath: "lib/assets/images/q_azul.png",
    primaryColor: const Color(0xFF00E5FF), // Celeste Yaqbit
    accentColor: const Color(0xFF00B0FF),
    backgroundColor: const Color(0xFF0D1B2A), // Azul marino oscuro
  ),
  AppTheme(
    name: "Yaqbit Blanco",
    logoPath: "lib/assets/images/q_blanco.png",
    primaryColor: Colors.white,
    accentColor: const Color(0xFFFFFFFF),
    backgroundColor: const Color(0xFF121212), // Negro puro elegante
  ),
  AppTheme(
    name: "Yaqbit Electrico",
    logoPath: "lib/assets/images/q_azul.png",
    primaryColor: const Color(0xFF00FFFF),
    accentColor: const Color(0xFF00D4FF),
    backgroundColor: const Color(0xFF001F3F), // Azul profundo
  ),
];
