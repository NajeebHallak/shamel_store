import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:flutter/material.dart';

class AppTextStyle {
  static TextStyle textStyleRedColor(BuildContext context) => TextStyle(
    fontSize: 10.rSp,
    color: Theme.of(context).colorScheme.secondary,
    fontWeight: FontWeight.bold,
  );
  static TextStyle textStyleTitleBold(BuildContext context) => TextStyle(
    fontFamily: 'ArefRuqaa',
    fontSize: 20.rSp,
    fontWeight: FontWeight.bold,
    color: Theme.of(context).colorScheme.onSurface,
  );
  static TextStyle textStyleTitle(BuildContext context) => TextStyle(
    fontFamily: 'ArefRuqaa',
    fontSize: 16.rSp,

    color: Theme.of(context).colorScheme.onSurface,
  );
  // 2. نص توضيحي فرعي (Label)
  static TextStyle textStylelabel(BuildContext context) => TextStyle(
    fontSize: 12.rSp,
    color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
  );

  // 3. نص الأزرار
  static TextStyle textStyleButtonTitle(BuildContext context) => TextStyle(
    fontSize: 14.rSp,
    fontWeight: FontWeight.bold,
    color: Theme.of(context).colorScheme.onPrimary,
  );
  // 🌟 إنشاء TextTheme موحد ومجهز بجميع الألوان بناءً على الـ ColorScheme الممرر
  static TextStyle textStyleButton(BuildContext context) => TextStyle(
    fontSize: 14.rSp,
    fontWeight: FontWeight.bold,
    color: Theme.of(context).colorScheme.onPrimaryContainer,
  );
  static TextStyle textStyleInLogInSignUpTitle(BuildContext context) =>
      TextStyle(
        // Using AppFontSize instead of hardcoded 28
        // fontFamily: 'ArefRuqaa',
        fontSize: 28.rSp,
        fontWeight: FontWeight.bold,
        color: Colors.white,
        shadows: const [
          Shadow(color: Colors.black45, blurRadius: 10, offset: Offset(0, 4)),
        ],
      );
  static TextStyle textStyleInLogInSignUp(BuildContext context) => TextStyle(
    // Using AppFontSize instead of hardcoded 16
    // fontFamily: 'ArefRuqaa',
    fontSize: 16.rSp,
    color: Colors.white.withValues(alpha: 0.8),
  );

  static textStyleSubTitle(BuildContext context) {}

  static textStyleTitleMedium(BuildContext context) {}
}
