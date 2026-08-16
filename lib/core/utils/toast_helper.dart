import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:cherry_toast/cherry_toast.dart';
import 'package:cherry_toast/resources/arrays.dart';
import 'package:flutter/material.dart';

class ToastHelper {
  // 🟢 تنبيه النجاح
  static void showSuccess(
    BuildContext context, {
    required String message,
    required AppLocalizations l10n,
    String? title,
  }) {
    CherryToast.success(
      title: Text(
        title ?? l10n.success,
        style: AppTextStyle.textStyleTitleBold(context),
      ),
      description: Text(message, style: AppTextStyle.textStyleTitle(context)),
      animationType: AnimationType.fromTop,
      toastDuration: const Duration(seconds: 3),
    ).show(context);
  }

  // 🔴 تنبيه الخطأ
  static void showError(
    BuildContext context, {
    required String message,
    required AppLocalizations l10n,
    String? title,
  }) {
    CherryToast.error(
      title: Text(
        title ?? l10n.error,
        style: AppTextStyle.textStyleTitleBold(context),
      ),
      description: Text(message, style: AppTextStyle.textStyleTitle(context)),
      animationType: AnimationType.fromTop,
      toastDuration: const Duration(seconds: 20),
    ).show(context);
  }
}
