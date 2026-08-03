import 'package:al_attrash/core/utils/consts.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';

class OtpVerificationWidget extends StatelessWidget {
  final Function(String) onCompleted;
  const OtpVerificationWidget({super.key, required this.onCompleted});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    // التصميم الافتراضي للخانة (يأخذ ألوان الثيم الخاص بك)
    final defaultPinTheme = PinTheme(
      width: 56.rW,
      height: 60.rH,
      textStyle: TextStyle(
        fontSize: 22.rSp,
        fontWeight: FontWeight.bold,
        color: colorScheme.onSurface,
      ),
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer.withValues(alpha: 0.3),
        borderRadius: Consts.kBorderRadius,
        border: Border.all(color: colorScheme.primary.withValues(alpha: 0.3)),
      ),
    );

    return Pinput(
      length: 6, // عدد خانات الكود (مثلاً 4 أو 6)
      defaultPinTheme: defaultPinTheme,

      // شكل الخانة عند التركيز عليها للكتابة
      focusedPinTheme: defaultPinTheme.copyWith(
        decoration: defaultPinTheme.decoration!.copyWith(
          border: Border.all(color: colorScheme.primary, width: 2.rW),
        ),
      ),

      // يتم استدعاؤها فور اكتمال إدخال الأرقام
      onCompleted: onCompleted,
    );
  }
}
