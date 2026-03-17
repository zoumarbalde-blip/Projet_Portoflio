import 'package:flutter/material.dart';
import 'main_navigator.dart';
 
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}
 
class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late AnimationController _logoCtrl, _textCtrl, _progressCtrl;
  late Animation<double> _logoScale, _logoOp, _textOp, _progressVal;
  late Animation<Offset> _textSlide;
 
  @override
  void initState() {
    super.initState();
    _logoCtrl     = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
    _textCtrl     = AnimationController(vsync: this, duration: const Duration(milliseconds: 700));
    _progressCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1600));
 
    _logoScale   = Tween<double>(begin: 0.3, end: 1.0).animate(CurvedAnimation(parent: _logoCtrl, curve: Curves.elasticOut));
    _logoOp      = Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(parent: _logoCtrl, curve: const Interval(0.0, 0.5)));
    _textOp      = Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(parent: _textCtrl, curve: Curves.easeOut));
    _textSlide   = Tween<Offset>(begin: const Offset(0, 0.4), end: Offset.zero).animate(CurvedAnimation(parent: _textCtrl, curve: Curves.easeOutCubic));
    _progressVal = Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(parent: _progressCtrl, curve: Curves.easeInOut));
 
    _run();
  }
 
  Future<void> _run() async {
    await Future.delayed(const Duration(milliseconds: 200));
    _logoCtrl.forward();
    await Future.delayed(const Duration(milliseconds: 500));
    _textCtrl.forward();
    _progressCtrl.forward();
    await Future.delayed(const Duration(milliseconds: 2200));
    if (!mounted) return;
    Navigator.of(context).pushReplacement(PageRouteBuilder(
      pageBuilder: (_, __, ___) => const MainNavigator(),
      transitionDuration: const Duration(milliseconds: 600),
      transitionsBuilder: (_, anim, __, child) => FadeTransition(opacity: anim, child: child),
    ));
  }
 
  @override
  void dispose() { _logoCtrl.dispose(); _textCtrl.dispose(); _progressCtrl.dispose(); super.dispose(); }
 
  @override
  Widget build(BuildContext context) => Scaffold(
    body: Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft, end: Alignment.bottomRight,
          colors: [Color(0xFF0F172A), Color(0xFF1E3A8A), Color(0xFF1A56DB)],
          stops: [0.0, 0.5, 1.0],
        ),
      ),
      child: Stack(children: [
        Positioned(top: -80, right: -60,   child: _dot(250, 0.05)),
        Positioned(bottom: -100, left: -80, child: _dot(300, 0.04)),
        Positioned(top: 100, right: 80,    child: _dot(60, 0.08)),
        Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          ScaleTransition(scale: _logoScale,
            child: FadeTransition(opacity: _logoOp,
              child: Container(
                width: 110, height: 110,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.13),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white.withOpacity(0.3), width: 2.5),
                ),
                child: const Center(child: Text('IB',
                    style: TextStyle(color: Colors.white, fontSize: 38,
                        fontWeight: FontWeight.w900, letterSpacing: 2))),
              ),
            ),
          ),
          const SizedBox(height: 32),
          SlideTransition(position: _textSlide,
            child: FadeTransition(opacity: _textOp,
              child: Column(children: [
                const Text('Iboune Oumar Baldé',
                    style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w800)),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.14),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text('Flutter Developer · DEC TSI',
                      style: TextStyle(color: Color(0xFFBFDBFE), fontSize: 14, fontWeight: FontWeight.w500)),
                ),
              ]),
            ),
          ),
        ])),
        Positioned(bottom: 60, left: 60, right: 60,
          child: FadeTransition(opacity: _textOp,
            child: Column(children: [
              AnimatedBuilder(animation: _progressVal,
                builder: (_, __) => ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: _progressVal.value, minHeight: 3,
                    backgroundColor: Colors.white.withOpacity(0.2),
                    valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const Text('Loading portfolio...', style: TextStyle(color: Color(0xFF93C5FD), fontSize: 12)),
            ]),
          ),
        ),
      ]),
    ),
  );
 
  Widget _dot(double s, double o) => Container(
    width: s, height: s,
    decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withOpacity(o)),
  );
}