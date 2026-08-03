import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:flutter/material.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';

class CustomizationPill extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onTap;

  const CustomizationPill({
    super.key,
    required this.text,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20.rW),
      child: Container(
        padding: Consts.kPadding,
        decoration: BoxDecoration(
          color: isSelected
              ? colorScheme.primary
              : colorScheme.primaryContainer.withValues(alpha: 0.3),
          border: Border.all(
            color: colorScheme.primary,
            width: isSelected ? 0 : 1,
          ),
          borderRadius: BorderRadius.circular(20.rW),
        ),
        child: Text(
          text,
          style: AppTextStyle.textStyleTitle(context).copyWith(
            color: isSelected ? colorScheme.onPrimary : colorScheme.onSurface,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
