// home_screen.dart
import 'package:flutter/material.dart';
import '../data/theme_data.dart';
import '../widgets/theme_switch_button.dart';
import '../widgets/animated_logo.dart';
import '../widgets/title.dart';
import '../widgets/counter_text.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;
  int clickCount = 0;

  void changeTheme() {
    setState(() {
      currentIndex = (currentIndex + 1) % appThemes.length;
      clickCount++;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("¡Tema: ${appThemes[currentIndex].name}!"),
        backgroundColor: appThemes[currentIndex].primaryColor,
        duration: const Duration(milliseconds: 800),
      ),
    );
  }

  AppTheme get currentTheme => appThemes[currentIndex];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: currentTheme.backgroundColor,
      appBar: AppBar(
        title: const Text("Cambiador de Temas"),
        backgroundColor: currentTheme.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ThemeTitle(color: currentTheme.primaryColor),
              const SizedBox(height: 50),
              AnimatedLogo(
                logoPath: currentTheme.logoPath,
                borderColor: currentTheme.primaryColor,
              ),
              const SizedBox(height: 60),

              ThemeSwitchButton(
                onPressed: changeTheme,
                buttonColor: currentTheme.primaryColor,
              ),

              const SizedBox(height: 30),
              CounterText(count: clickCount),
            ],
          ),
        ),
      ),
    );
  }
}
