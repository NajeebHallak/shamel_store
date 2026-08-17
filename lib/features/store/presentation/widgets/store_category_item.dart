import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:flutter/material.dart';

class StoreCategoryItem extends StatelessWidget {
  const StoreCategoryItem({
    super.key,
    required this.isSelected,
    required this.colorScheme,
    required this.categoryName,
    required this.onTap,
    this.onDoubleTap,
  });

  final bool isSelected;
  final ColorScheme colorScheme;
  final String categoryName;
  final VoidCallback onTap;
  final void Function()? onDoubleTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 6.rW, vertical: 4.rH),
      child: GestureDetector(
        onDoubleTap: onDoubleTap,
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          decoration: BoxDecoration(
            borderRadius: Consts.kBorderRadius,
            color: isSelected
                ? colorScheme.primaryContainer
                : colorScheme.secondaryContainer,
            // 1. حواف بارزة عند التحديد
            border: Border.all(
              color: isSelected ? colorScheme.primary : Colors.transparent,
              width: 2.0,
            ),
            // 2. تأثير الإضاءة (Glow Effect) باستخدام التوهج المزدوج
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: colorScheme.primary.withValues(alpha: 0.6),
                      blurRadius: 1,
                      spreadRadius: 1,
                    ),
                    BoxShadow(
                      color: colorScheme.primary.withValues(alpha: 0.3),
                      blurRadius: 1,
                      spreadRadius: 0,
                    ),
                  ]
                : [],
          ),
          child: Padding(
            padding: Consts.kPadding,
            child: Center(
              child: Text(
                categoryName,
                style: AppTextStyle.textStyleTitleBold(context).copyWith(
                  color: isSelected
                      ? colorScheme.onPrimaryContainer
                      : colorScheme.onSecondaryContainer,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
