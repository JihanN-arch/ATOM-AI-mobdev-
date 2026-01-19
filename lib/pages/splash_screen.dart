import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project1/pages/home_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _iconAnimation;
  late Animation<double> _textFade;

  @override
  void initState() {
    //saat widget muncul
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    );

    // ICON SLIDE
    _iconAnimation = TweenSequence<Offset>([
      TweenSequenceItem(
        tween: Tween(
          begin: const Offset(0, -1.3),
          end: const Offset(0, 0.0),
        ).chain(CurveTween(curve: Curves.easeOut)),
        weight: 70,
      ),
      // Text diem
      TweenSequenceItem(tween: ConstantTween(const Offset(0, 0.0)), weight: 30),
    ]).animate(_controller);

    // TEXT FADE IN
    _textFade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.5, 0.8, curve: Curves.easeIn),
      ),
    );

    _controller
        .forward(); // Taro di sini soalnya animasi belum siap kalo kita taro diatas

    // NEXT PAGE
    Future.delayed(const Duration(milliseconds: 2600), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomePage()),
      );
    });
  }

  @override
  void dispose() {
    // saat d=widget mati
    _controller.dispose();
    super.dispose(); //super ke state spalshscreen
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SlideTransition(
              position: _iconAnimation,
              child: const Icon(
                FontAwesomeIcons.atom,
                color: Color(0xff008170),
                size: 80,
              ),
            ),
            const SizedBox(height: 12),
            FadeTransition(
              opacity: _textFade,
              child: Text(
                "ATOM",
                style: GoogleFonts.alfaSlabOne(
                  color: Color(0xff008170),
                  fontSize: 40,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
