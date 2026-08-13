import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:flutter/material.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';

class FloatingCustomButton extends StatelessWidget {
  final String text;
  final IconData icon;
  final VoidCallback onPressed;

  const FloatingCustomButton({
    super.key,
    required this.text,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    // 🎨 تحديد خلفية الزر من الثيم:
    // في اللايت مود: لون الكروت/الأبيض الناصع
    // في الدارك مود: لون حاوية بارزة لتبدو كأنها تطفو فوق Scaffold

    return Container(
      width: MediaQuery.of(context).size.width * 0.85,
      height: Consts.kHeightButtonsTitle,
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer, // 👈 التنسيق المأخوذ من الثيم
        borderRadius: Consts.kBorderRadius,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(
              alpha: isDark ? 0.3 : 0.08,
            ), // يتكيف الظل مع الثيم
            blurRadius: 16,
            spreadRadius: 1,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: Consts.kBorderRadius,
          onTap: onPressed,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // 1️⃣ النص بالمنتصف ولونه مأخوذ من الثيم
              Text(text, style: AppTextStyle.textStyleButton(context)),

              // 2️⃣ الأيقونة يساراً ولونها المباشر من لون الثيم الرئيسي
              Positioned(
                left: 16.rW,
                child: Icon(
                  icon,
                  color: colorScheme
                      .primary, // 👈 اللون الذهبي/الرئيسي الخاص بتطبيقك
                  size: Consts.kSizedIcon,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
