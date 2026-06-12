import 'dart:io';

import 'package:flutter/material.dart';

import 'screens/home.dart';
import 'screens/guide.dart';
import 'screens/splash.dart';
import 'screens/detection.dart';

import 'widgets/bottom_nav.dart';

import 'services/fish_analysis.dart';

import 'utils/constants.dart';

// ======================================================
// GLOBAL SERVICES
// ======================================================

final FishAnalysisService fishAnalysisService =
    FishAnalysisService();

// ======================================================
// STATUS MODEL
// ======================================================

bool isYoloReady = true;

bool isMobileNetReady = true;

bool isAiModelReady = true;

// ======================================================
// MAIN
// ======================================================

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  debugPrint(
    "🤖 STATUS AI MODEL: Backend prediction mode is active ($apiBaseUrl)",
  );

  runApp(
    const MyApp(),
  );
}

// ======================================================
// MY APP
// ======================================================

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner:
          false,

      title:
          "Deteksi Kesegaran Ikan Tongkol",

      theme: ThemeData(
        useMaterial3: true,

        fontFamily: 'Roboto',

        scaffoldBackgroundColor:
            lightBg,

        colorScheme:
            ColorScheme.fromSeed(
          seedColor: primaryTeal,
        ),
      ),

      home: const SplashScreen(),
    );
  }
}

// ======================================================
// MAIN NAVIGATION
// ======================================================

class MainNavigation
    extends StatefulWidget {
  const MainNavigation({
    super.key,
  });

  @override
  State<MainNavigation>
      createState() =>
          _MainNavigationState();
}

class _MainNavigationState
    extends State<MainNavigation> {
  int _currentIndex = 0;

  File? _selectedImage;

  // ====================================================
  // UPDATE IMAGE
  // ====================================================

  void _updateImage(File? file) {
    if (!mounted) return;

    setState(() {
      _selectedImage = file;
    });
  }

  // ====================================================
  // CHANGE TAB
  // ====================================================

  void _changeTab(int index) {
    if (!mounted) return;

    setState(() {
      _currentIndex = index;
    });
  }

  // ====================================================
  // BUILD
  // ====================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,

      body: IndexedStack(
        index: _currentIndex,

        children: [
          // ============================================
          // HOME PAGE
          // ============================================

          const BerandaPage(),

          // ============================================
          // DETECTION PAGE
          // ============================================

          DeteksiIkanPage(
            key: ValueKey(
              _selectedImage?.path ??
                  "empty_image",
            ),

            currentImage:
                _selectedImage,

            onImageSelected:
                _updateImage,
          ),

          // ============================================
          // GUIDE PAGE
          // ============================================

          const PanduanPage(),
        ],
      ),

      // ============================================
      // BOTTOM NAVIGATION
      // ============================================

      bottomNavigationBar:
          CustomBottomNav(
        activeIndex:
            _currentIndex,

        onTap: _changeTab,

        onCameraTap: () {
          _changeTab(1);
        },
      ),
    );
  }
}