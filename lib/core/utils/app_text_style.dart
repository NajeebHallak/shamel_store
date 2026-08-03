import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:flutter/material.dart';

class AppTextStyle {
  static TextStyle textStyleRedColor(BuildContext context) => TextStyle(
    fontSize: AppFontSize.caption,
    color: Theme.of(context).colorScheme.secondary,
    fontWeight: FontWeight.bold,
  );
  static TextStyle textStyleTitleBold(BuildContext context) => TextStyle(
    fontFamily: 'ArefRuqaa',
    fontSize: AppFontSize.titleMedium,
    fontWeight: FontWeight.bold,
    color: Theme.of(context).colorScheme.onSurface,
  );
  static TextStyle textStyleTitle(BuildContext context) => TextStyle(
    fontFamily: 'ArefRuqaa',
    fontSize: AppFontSize.bodyLarge,

    color: Theme.of(context).colorScheme.onSurface,
  );
  // 2. نص توضيحي فرعي (Label)
  static TextStyle textStylelabel(BuildContext context) => TextStyle(
    fontSize: AppFontSize.bodySmall,
    color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
  );

  // 3. نص الأزرار
  static TextStyle textStyleButtonTitle(BuildContext context) => TextStyle(
    fontSize: AppFontSize.bodyMedium,
    fontWeight: FontWeight.bold,
    color: Theme.of(context).colorScheme.onPrimary,
  );
  // 🌟 إنشاء TextTheme موحد ومجهز بجميع الألوان بناءً على الـ ColorScheme الممرر
  static TextStyle textStyleButton(BuildContext context) => TextStyle(
    fontSize: AppFontSize.bodyMedium,
    fontWeight: FontWeight.bold,
    color: Theme.of(context).colorScheme.onPrimaryContainer,
  );
}
