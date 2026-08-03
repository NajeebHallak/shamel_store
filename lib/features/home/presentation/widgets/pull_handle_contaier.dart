import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:flutter/material.dart';

class PullHandleContaier extends StatelessWidget {
  const PullHandleContaier({super.key, required this.colorScheme});

  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 40.rW,
        height: 4.rH,
        decoration: BoxDecoration(
          color: colorScheme.onSurfaceVariant.withValues(alpha: 0.4),
          borderRadius: BorderRadius.circular(2.rW),
        ),
      ),
    );
  }
}
