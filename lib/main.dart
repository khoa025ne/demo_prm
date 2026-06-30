import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'screens/home_screen.dart';
import 'screens/animated_container_demo.dart';
import 'screens/animated_opacity_demo.dart';
import 'screens/explicit_animation_demo.dart';
import 'screens/hero_animation_demo.dart';
import 'screens/combined_animation_demo.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: !kReleaseMode,
      builder: (context) => const AnimationDemoApp(),
    ),
  );
}

class AnimationDemoApp extends StatelessWidget {
  const AnimationDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Curated Harmonious Palette (Dark Navy, Flutter Blue, and Cyan)
    const Color darkNavy = Color(0xFF0A192F);
    const Color slateNavy = Color(0xFF172A45);
    const Color flutterBlue = Color(0xFF0175C2);
    const Color cyanAccent = Color(0xFF00E5FF);
    const Color textColor = Color(0xFFCCD6F6);
    const Color mutedTextColor = Color(0xFF8892B0);

    return MaterialApp(
      title: 'Flutter Animation Demo',
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: darkNavy,
        
        // Define standard ColorScheme
        colorScheme: const ColorScheme.dark(
          primary: flutterBlue,
          secondary: cyanAccent,
          surface: slateNavy,
          onPrimary: Colors.white,
          onSecondary: darkNavy,
          onSurface: textColor,
        ),

        // Custom styling for standard UI elements
        appBarTheme: const AppBarTheme(
          backgroundColor: darkNavy,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
          iconTheme: IconThemeData(color: cyanAccent, size: 28),
        ),

        // Card Styling
        cardTheme: const CardTheme(
          color: slateNavy,
          elevation: 8,
          margin: EdgeInsets.all(8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(20)),
          ),
        ),

        // Elevated Button Styling
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: flutterBlue,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            textStyle: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.0,
            ),
            elevation: 4,
          ),
        ),

        // Text Buttons
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: cyanAccent,
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        // Standard Text Theme with generous sizing for project screens
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.2,
          ),
          headlineMedium: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
          titleLarge: TextStyle(
            color: cyanAccent,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
          bodyLarge: TextStyle(
            color: textColor,
            fontSize: 18,
            height: 1.5,
          ),
          bodyMedium: TextStyle(
            color: mutedTextColor,
            fontSize: 15,
            height: 1.4,
          ),
        ),
      ),
      
      // Setup routes for structured navigation
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/animated-container': (context) => const AnimatedContainerDemo(),
        '/animated-opacity': (context) => const AnimatedOpacityDemo(),
        '/explicit-animation': (context) => const ExplicitAnimationDemo(),
        '/hero-animation': (context) => const HeroAnimationDemo(),
        '/combined-animation': (context) => const CombinedAnimationDemo(),
      },
    );
  }
}
