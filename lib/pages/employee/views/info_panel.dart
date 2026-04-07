import 'package:compliance/l10n/gen/app_localizations.dart';
import 'package:compliance/utils/my_widgets.dart';
import 'package:flutter/material.dart';
import '../../../utils/app_color.dart';

class InfoPanel extends StatefulWidget {
  const InfoPanel({super.key});

  @override
  State<InfoPanel> createState() => _InfoPanelState();
}

class _InfoPanelState extends State<InfoPanel> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Container(
      width: MediaQuery.of(context).size.width * 0.5,
      // REMOVE: color: AppColors.black,
      // ADD: decoration with LinearGradient
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            // Create a nice depth: Lighter black -> Pure black
            Colors.grey.shade900,
            AppColors.black,
          ],
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 45),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          // --- 1. LOGO ANIMATION ---
          _SlideFadeTransition(
            animation: _controller,
            delay: 0,
            offset: const Offset(0, -0.5),
            child: Image.asset(
              'assets/a.png',
              width: MediaQuery.of(context).size.width * 0.45,
              height: MediaQuery.of(context).size.height * 0.13,
            ),
          ),

          const SizedBox(height: 30),

          // --- 2. COMPANY NAME ---
          _SlideFadeTransition(
            animation: _controller,
            delay: 1,
            offset: const Offset(0, 0.5),
            child: myText(
              text: l10n.companyName,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.w400,
                letterSpacing: 1.2,
              ),
            ),
          ),

          const SizedBox(height: 12),

          // --- 3. WELCOME MESSAGE ---
          _SlideFadeTransition(
            animation: _controller,
            delay: 2,
            offset: const Offset(0, 0.5),
            child: myText(
              text: l10n.welcomeMessage,
              style: TextStyle(
                color: Colors.white.withOpacity(0.8),
                fontSize: 18,
                fontWeight: FontWeight.w300,
              ),
            ),
          ),

          const SizedBox(height: 40),
        ],
      ),
    );
  }
}

// --- REUSABLE ANIMATION WIDGET (Unchanged) ---
class _SlideFadeTransition extends StatelessWidget {
  final Animation<double> animation;
  final int delay;
  final Widget child;
  final Offset offset;

  const _SlideFadeTransition({
    required this.animation,
    required this.delay,
    required this.child,
    this.offset = const Offset(0, 0.5),
  });

  @override
  Widget build(BuildContext context) {
    final start = (delay * 0.2).clamp(0.0, 1.0);
    final end = (start + 0.4).clamp(0.0, 1.0);

    final curvedAnimation = CurvedAnimation(
      parent: animation,
      curve: Interval(start, end, curve: Curves.easeOutQuart),
    );

    return FadeTransition(
      opacity: curvedAnimation,
      child: SlideTransition(
        position: Tween<Offset>(begin: offset, end: Offset.zero)
            .animate(curvedAnimation),
        child: child,
      ),
    );
  }
}