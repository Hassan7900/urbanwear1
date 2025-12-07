// lib/main.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // 👈 ADD
import 'package:urbanwear1/services/cart_provider.dart'; // 👈 ADD

import 'package:urbanwear1/screens/onboarding_screen.dart';
import 'package:urbanwear1/screens/login_screen.dart';
import 'package:urbanwear1/services/onboarding_manager.dart';

// 👇 Theme Manager (UNCHANGED)
class ThemeManager {
  static ValueNotifier<ThemeMode> themeNotifier =
  ValueNotifier(ThemeMode.system);

  static void toggleTheme(bool isDark) {
    themeNotifier.value = isDark ? ThemeMode.dark : ThemeMode.light;
  }

  static void setSystemTheme() {
    themeNotifier.value = ThemeMode.system;
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    MultiProvider( // 👈 PROVIDER WRAPPER
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: const UrbanWearApp(),
    ),
  );
}

class UrbanWearApp extends StatelessWidget {
  const UrbanWearApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeManager.themeNotifier,
      builder: (context, currentThemeMode, child) {
        return MaterialApp(
          title: 'Urban Wear 1.0',
          debugShowCheckedModeBanner: false,
          themeMode: currentThemeMode,

          theme: ThemeData(
            useMaterial3: true,
            colorScheme:
            ColorScheme.fromSeed(seedColor: Colors.greenAccent),
            scaffoldBackgroundColor: Colors.grey[50],
            appBarTheme: const AppBarTheme(
              backgroundColor: Colors.white,
              surfaceTintColor: Colors.transparent,
              iconTheme: IconThemeData(color: Colors.black),
              titleTextStyle: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w600,
                fontSize: 18,
              ),
            ),
          ),

          darkTheme: ThemeData(
            useMaterial3: true,
            brightness: Brightness.dark,
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.greenAccent,
              brightness: Brightness.dark,
            ),
            scaffoldBackgroundColor: const Color(0xFF121212),
            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFF1E1E1E),
              surfaceTintColor: Colors.transparent,
              iconTheme: IconThemeData(color: Colors.white),
              titleTextStyle: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 18,
              ),
            ),
          ),

          home: const SplashScreen(),
        );
      },
    );
  }
}

// 👇 Splash Screen (UNCHANGED)
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToNextScreen();
  }

  Future<void> _navigateToNextScreen() async {
    final hasSeenOnboarding = await OnboardingManager.hasSeenOnboarding();
    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) =>
        hasSeenOnboarding ? const LoginScreen() : const OnboardingScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFf2c82e),
      body: Stack(
        children: [
          Container(color: const Color(0xFFf2c82e)),

          Center(
            child: Image.asset(
              'assets/splash.png',
              fit: BoxFit.contain,
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
            ),
          ),

          Positioned(
            bottom: 60,
            left: 0,
            right: 0,
            child: Column(
              children: const [
                CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
                SizedBox(height: 20),
                Text(
                  'Loading...',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
