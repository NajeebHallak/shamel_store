import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/features/setting/presentation/widgets/delete_account_alert_dialog.dart';
import 'package:flutter/material.dart';

class DeleteAccounShowtDialog extends StatelessWidget {
  final ColorScheme colorScheme;
  final AppLocalizations l10n;

  const DeleteAccounShowtDialog({
    super.key,
    required this.colorScheme,
    required this.l10n,
  });

  /// 👈 دالة الاستدعاء المباشرة لتسهيل الاستخدام من أي مكان في الـ UI
  static Future<void> show({
    required BuildContext context,
    required AppLocalizations l10n,
  }) {
    return showDialog(
      context: context,
      builder: (dialogContext) {
        final colorScheme = Theme.of(dialogContext).colorScheme;

        return DeleteAccounShowtDialog(colorScheme: colorScheme, l10n: l10n);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return DeleteAccountAlertDialog(colorScheme: colorScheme, l10n: l10n);
  }
}
