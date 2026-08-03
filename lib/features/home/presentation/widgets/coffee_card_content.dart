import 'package:flutter/material.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';

class CoffeeCardContent extends StatelessWidget {
  const CoffeeCardContent({
    super.key,
    required this.colorScheme,
    required this.coffeeImages,
    required this.coffees,
  });

  final ColorScheme colorScheme;
  final String coffeeImages;
  final String coffees;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140.rW,
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: Consts.kBorderRadius,
        border: Border.all(
          color: colorScheme.primaryContainer.withValues(alpha: 0.5),
          width: 2.rW,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 5,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          // صورة القهوة
          Expanded(
            flex: 3,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.vertical(
                  top: Consts.kBorderCircularSheet,
                ),
                image: DecorationImage(
                  image: NetworkImage(coffeeImages),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          // تفاصيل القهوة
          Expanded(
            flex: 2,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  coffees,
                  style: AppTextStyle.textStyleTitle(context).copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: AppFontSize.bodyLarge,
                  ),
                ),
                AppGap.h4,
                Text(
                  '15.00 \$',
                  style: AppTextStyle.textStyleButtonTitle(
                    context,
                  ).copyWith(color: colorScheme.primary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
