import 'package:flutter/material.dart';

class AnimatedLogo extends StatelessWidget {
  final String logoPath;
  final Color borderColor;

  const AnimatedLogo({
    super.key,
    required this.logoPath,
    required this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 600),
      curve: Curves.elasticOut,
      builder: (context, value, child) {
        return Transform.scale(
          scale: 0.8 + (value * 0.2),
          child: Container(
            width: 280,
            height: 280,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: borderColor, width: 10),
              boxShadow: [
                BoxShadow(
                  color: borderColor.withOpacity(0.4),
                  blurRadius: 30,
                  spreadRadius: 8,
                ),
              ],
            ),
            child: ClipOval(child: Image.asset(logoPath, fit: BoxFit.contain)),
          ),
        );
      },
    );
  }
}
