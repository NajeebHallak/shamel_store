import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/services/cache_helper.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/utils/toast_helper.dart';
import 'package:al_attrash/features/setting/presentation/widgets/content_alert_dialog.dart';
import 'package:al_attrash/core/wigets/custom_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class UpdateAccountAlertDialog extends StatelessWidget {
  const UpdateAccountAlertDialog({
    super.key,
    required this.l10n,
    required this.formKey,
    required this.nameController,
    required this.emailController,
    required this.colorScheme,
  });

  final AppLocalizations l10n;
  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;
  final TextEditingController emailController;
  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        l10n.updateTheAccount,
        style: AppTextStyle.textStyleTitleBold(context),
      ),
      content: Form(
        key: formKey,
        child: ContentAlertDialog(
          l10n: l10n,
          nameController: nameController,
          emailController: emailController,
        ),
      ),
      actions: [
        // زر الإلغاء
        FractionallySizedBox(
          widthFactor: 0.34, // 👈 التحكم بالعرض من الخرج
          child: CustomElevatedButton(
            text: l10n.cancel,

            color: colorScheme.secondary,
            onPressed: () => GoRouter.of(context).pop(),
          ),
        ),
        // زر الحفظ
        CustomElevatedButton(
          text: l10n.confirm,
          onPressed: () async {
            if (formKey.currentState!.validate()) {
              // حفظ القيم الجديدة في الكاش
              await CacheHelper.saveData(
                key: Consts.kNameKye,
                value: nameController.text.trim(),
              );
              await CacheHelper.saveData(
                key: Consts.kEmailKye,
                value: emailController.text.trim(),
              );

              GoRouter.of(context).pop();
              GoRouter.of(context).pop();
              ToastHelper.showSuccess(
                l10n: l10n,
                context,
                message: l10n.changesSavedSuccessfully,
              );
            }
          },
          color: colorScheme.primary,
          widthFactor: 0.44,
        ),
      ],
    );
  }
}
