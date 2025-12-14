import 'package:flutter/material.dart';

class HangmanVisual extends StatelessWidget {
  const HangmanVisual({super.key, required this.step});

  final int step;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 250),
      switchInCurve: Curves.easeOut,
      switchOutCurve: Curves.easeIn,
      transitionBuilder: (child, animation) {
        return FadeTransition(
          opacity: animation,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.98, end: 1.0).animate(animation),
            child: child,
          ),
        );
      },
      child: Image.asset(
        'assets/images/hangman_$step.png',
        key: ValueKey(step),
        height: 150,
        fit: BoxFit.contain,
      ),
    );
  }
}
