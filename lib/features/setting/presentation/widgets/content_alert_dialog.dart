import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/features/setting/presentation/widgets/change_password_in_account_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';

class ContentAlertDialog extends StatelessWidget {
  const ContentAlertDialog({
    super.key,
    required this.l10n,
    required this.nameController,
    required this.emailController,
  });

  final AppLocalizations l10n;
  final TextEditingController nameController;
  final TextEditingController emailController;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // // 1️⃣ حقل تعديل الاسم
        ChangePasswordInAccountTextFormField(
          labelText: l10n.theNameIs,
          hintText: l10n.theNameIs,
          controller: nameController,
          prefixIcon: Icons.person,

          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return l10n.pleaseEnterNumber;
            }
            return null;
          },
        ),
        AppGap.h15,

        // 2️⃣ حقل تعديل الايميل
        ChangePasswordInAccountTextFormField(
          labelText: l10n.theEmailIs,
          hintText: l10n.theEmailIs,
          controller: emailController,
          keyboardType: TextInputType.emailAddress,
          prefixIcon: Icons.email,

          validator: (value) {
            final trimmedValue = value?.trim() ?? '';

            // 1️⃣ ألا يكون الحقل فارغاً
            if (trimmedValue.isEmpty) {
              return l10n.pleaseEnterEmail;
            }

            // 2️⃣ أن ينتهي بـ @gmail.com
            if (!trimmedValue.endsWith('@gmail.com')) {
              return l10n.emailMustEndWithGmail;
            }

            return null;
          },
        ),
      ],
    );
  }
}
