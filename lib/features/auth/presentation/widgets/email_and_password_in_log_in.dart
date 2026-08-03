import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/features/auth/presentation/widgets/custom_text_form_fild.dart';
import 'package:flutter/material.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';

class EmailAndPasswordInLogIn extends StatelessWidget {
  final TextEditingController textPasswordController;
  final TextEditingController textEmailController;
  const EmailAndPasswordInLogIn({
    super.key,
    required this.textPasswordController,
    required this.textEmailController,
  });
  // الكنترولر داخل StatelessWidget

  @override
  Widget build(BuildContext context) {
    AppLocalizations l10n = AppLocalizations.of(context)!;
    return Column(
      children: [
        CustomTextFormField(
          controller: textEmailController,
          labelText: l10n.yourEmail,
          prefixIcon: Icons.email,
          keyboardType: TextInputType.emailAddress,

          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return l10n.pleaseEnterEmail;
            }
            if (!value.trim().toLowerCase().endsWith('@gmail.com')) {
              return l10n.emailMustEndWithGmail;
            }
            return null;
          },
        ),
        AppGap.h20,

        CustomTextFormField(
          controller: textPasswordController,
          labelText: l10n.yourPassword,
          prefixIcon: Icons.lock,
          suffixIcon: Icons.remove_red_eye,
          keyboardType: TextInputType.visiblePassword,
          obscureText: true,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return l10n.pleaseEnterPassword;
            }
            if (value.trim().length < 8) {
              return l10n.passwordMustBeAtLeast8Characters;
            }
            return null;
          },
        ),
        AppGap.h10,
      ],
    );
  }
}
