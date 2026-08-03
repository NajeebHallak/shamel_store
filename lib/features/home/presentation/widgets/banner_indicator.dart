import 'package:flutter/material.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';

class BannerIndicator extends StatelessWidget {
  const BannerIndicator({super.key, required this.currentIndex});

  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (index) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: EdgeInsets.symmetric(horizontal: 4.rW),
          height: 8.rW,
          width: currentIndex == index ? 24.rW : 8.rW,
          decoration: BoxDecoration(
            color: currentIndex == index
                ? Theme.of(context).colorScheme.primary
                : Colors.white.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(4.rW),
          ),
        );
      }),
    );
  }
}
