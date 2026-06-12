import 'dart:async';
import 'package:flutter/material.dart';
import 'home.dart'; // Sesuaikan path ini

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  
  // Variabel untuk efek mengetik
  final String _fullText = "Halo, Selamat Datang!";
  String _displayedText = "";
  int _charIndex = 0;

  @override
  void initState() {
    super.initState();
    
    // 1. Animasi Logo (Breathing Effect)
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);

    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );

    // 2. Jalankan Efek Mengetik
    _startTypewriter();

    // 3. Pindah ke Beranda setelah 4 detik
    Timer(const Duration(milliseconds: 4000), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          PageRouteBuilder(
            pageBuilder: (context, anim, secAnim) => const BerandaPage(),
            transitionsBuilder: (context, anim, secAnim, child) {
              return FadeTransition(opacity: anim, child: child);
            },
            transitionDuration: const Duration(milliseconds: 800),
          ),
        );
      }
    });
  }

  void _startTypewriter() {
    Timer.periodic(const Duration(milliseconds: 100), (timer) {
      if (_charIndex < _fullText.length) {
        setState(() {
          _displayedText += _fullText[_charIndex];
          _charIndex++;
        });
      } else {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1c838d), Color(0xFF084e6b)],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo Ikan Bergerak
            ScaleTransition(
              scale: _animation.drive(Tween(begin: 0.85, end: 1.0)),
              child: Image.asset(
                'assets/images/Logo_Splash.png',
                width: 180,
              ),
            ),
            const SizedBox(height: 40),
            
            // Efek Teks Mengetik
            Text(
              _displayedText,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w300,
                letterSpacing: 1.5,
                fontStyle: FontStyle.italic,
              ),
            ),
            
            const SizedBox(height: 10),
            
            // Nama Aplikasi tetap diam/statis agar elegan
            const Text(
              "THYNNUSCAN",
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
                letterSpacing: 4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}