import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:flutter/material.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;

  final bool isLoading;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,

    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    // جلب ألوان الثيم المحددة في النظام/التطبيق تلقائياً
    final colorScheme = Theme.of(context).colorScheme;
    final borderRadius = Consts.kBorderRadius;

    return Material(
      child: Ink(
        decoration: BoxDecoration(
          // 1. أخذ اللون الرئيسي المعتمد في الثيم تلقائياً
          color: onPressed == null
              ? colorScheme.onSurface.withValues(alpha: 0.12) // لون الزر المعطل
              : colorScheme.primary,
          borderRadius: borderRadius,
          boxShadow: onPressed == null
              ? []
              : [
                  BoxShadow(
                    color: colorScheme.primary.withValues(alpha: 0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
        ),
        child: InkWell(
          onTap: onPressed,
          borderRadius: borderRadius, // قص تأثير الـ Splash بنفس انحناء الزر
          // 2. تخصيص لون الـ Splash ولون التحديد بلمسة مميزة
          splashColor: colorScheme.onPrimary.withValues(alpha: 0.25),
          highlightColor: colorScheme.onPrimary.withValues(alpha: 0.12),

          child: Container(
            padding: Consts.kPadding,
            alignment: Alignment.center,
            child: isLoading
                ? SizedBox(
                    height: 22.rH,
                    width: 22.rW,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        colorScheme.onPrimary,
                      ),
                    ),
                  )
                : Text(text, style: AppTextStyle.textStyleButtonTitle(context)),
          ),
        ),
      ),
    );
  }
}
