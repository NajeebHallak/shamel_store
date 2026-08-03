import 'package:flutter/material.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';

class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: Consts.kPadding,
      child: TextField(
        decoration: InputDecoration(
          hintText: 'ابحث عن قهوة، منتجات، عروض...',
          hintStyle: AppTextStyle.textStylelabel(context),
          prefixIcon: Icon(Icons.search, color: colorScheme.primary),
          // إضافة حواف جذابة لشريط البحث
          border: OutlineInputBorder(
            borderRadius: Consts.kBorderRadius,
            borderSide: BorderSide(
              color: colorScheme.primary.withValues(alpha: 0.5),
              width: 1.rW,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: Consts.kBorderRadius,
            borderSide: BorderSide(
              color: colorScheme.primary.withValues(alpha: 0.3),
              width: 1.rW,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: Consts.kBorderRadius,
            borderSide: BorderSide(color: colorScheme.primary, width: 2.rW),
          ),
          suffixIcon: Container(
            margin: EdgeInsets.all(6.rW),
            decoration: BoxDecoration(
              color: colorScheme.primary,
              borderRadius: AppRadius.kBorderRadiusSmall,
            ),
            child: Icon(
              Icons.tune,
              color: colorScheme.onPrimary,
              size: Consts.kSizedIcon,
            ),
          ),
        ),
      ),
    );
  }
}
