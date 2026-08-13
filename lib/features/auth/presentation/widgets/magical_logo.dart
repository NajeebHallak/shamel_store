import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';

class MagicalLogo extends StatelessWidget {
  final double size;

  const MagicalLogo({super.key, this.size = 220.0});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
          'assets/images/logo.png',
          // Ensure the logo scales responsively, but limit extreme inflation
          width: AppResponsive.setWidth(size),
          height: AppResponsive.setHeight(size),
          fit: BoxFit.contain,
        )
        .animate(onPlay: (controller) => controller.repeat(reverse: true))
        .scale(
          duration: 2.seconds,
          begin: const Offset(1.0, 1.0),
          end: const Offset(1.1, 1.1),
          curve: Curves.easeInOutSine,
        )
        .shimmer(
          duration: 2.seconds,
          color: Colors.white.withValues(alpha: 0.5),
        );
  }
}
