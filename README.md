# YaQbit Theme Switcher – Flutter Premium Demo

Una pantalla de bienvenida interactiva y profesional desarrollada en **Flutter** que permite cambiar dinámicamente entre temas visuales de la empresa **YaQbit**, con animaciones fluidas, contraste inteligente y diseño premium.

Ideal como **splash screen**, onboarding o demo de arquitectura limpia en Flutter.

## Características principales

- Cambio de tema cíclico con un solo toque  
- Logos oficiales Yaqbit (azul celeste y blanco) con fondo transparente  
- Animaciones suaves de entrada, rotación y brillo (glow)  
- Contraste automático: texto negro sobre fondo blanco cuando corresponde  
- AppBar, SnackBar y botón con colores dinámicos  
- Contador de cambios de tema  
- Arquitectura limpia y escalable (100% reutilizable)

## Estructura de carpetas
lib/
├── data/               → Modelos y datos (temas)
├── screens/            → Pantallas de la app
├── widgets/            → Componentes reutilizables
│   ├── animated_logo.dart
│   ├── theme_switch_button.dart
│   ├── theme_title.dart
│   └── counter_text.dart
└── main.dart
assets/images/          → Logos oficiales Yaqbit (PNG con transparencia)


## Cómo ejecutar el proyecto

```bash
# 1. Clonar el repositorio
git clone https://github.com/alddrinW/Actividad_2.2.git

# 2. Entrar al proyecto
cd Actividad_2.2

# 3. Instalar dependencias
flutter pub get

# 4. Ejecutar
flutter run
Soportado en: Android • iOS • Web • Windows • macOS • Linux
Tecnologías utilizadas

Flutter 3.24+
Dart 3.9+
Material 3 Design
TweenAnimationBuilder (animaciones declarativas)
StatefulWidget con gestión correcta de estado
