import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class GlossyBackground extends StatelessWidget {
  const GlossyBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.teal.shade700,
            Colors.teal.shade300,
            Colors.teal.shade200,
          ],
          begin: kIsWeb ? Alignment.bottomRight : Alignment.topLeft,
          end: kIsWeb ? Alignment.topLeft : Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -100,
            left: -100,
            child: _buildBlurredCircle(250, Colors.white.withOpacity(0.3)),
          ),

          Positioned(
            bottom: -120,
            right: -120,
            child: _buildBlurredCircle(300, Colors.white.withOpacity(0.2)),
          ),
        ],
      ),
    );
  }

  Widget _buildBlurredCircle(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
        child: Container(color: Colors.transparent),
      ),
    );
  }
}
