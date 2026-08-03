import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/services/cache_helper.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/utils/toast_helper.dart';
import 'package:al_attrash/features/setting/presentation/widgets/change_password_in_account_text_form_field.dart';
import 'package:al_attrash/core/wigets/custom_elevated_button.dart';
import 'package:al_attrash/features/setting/presentation/widgets/show_and_hide_password.dart';
import 'package:flutter/material.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';

class ChangePasswordFieldsSection extends StatefulWidget {
  const ChangePasswordFieldsSection({super.key});

  @override
  State<ChangePasswordFieldsSection> createState() =>
      _ChangePasswordFieldsSectionState();
}

class _ChangePasswordFieldsSectionState
    extends State<ChangePasswordFieldsSection> {
  bool isObscureText = true;
  late final TextEditingController _currentPasswordController;
  late final TextEditingController _newPasswordController;
  late final TextEditingController _confirmPasswordController;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _currentPasswordController = TextEditingController();
    _newPasswordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    // 👈 تدمير الـ Controllers هنا عند إغلاق الشاشة
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (formKey.currentState!.validate()) {
      await CacheHelper.saveData(
        key: Consts.kPasswordKye,
        value: _confirmPasswordController.text,
      );

      print(' ${_confirmPasswordController.text}');
      ToastHelper.showSuccess(
        l10n: AppLocalizations.of(context)!,
        context,
        message: AppLocalizations.of(context)!.passwordChangedSuccessfully,
      );
      _confirmPasswordController.clear();
      _newPasswordController.clear();
      _currentPasswordController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: Consts.kPadding,
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.currentPassword,
              style: AppTextStyle.textStylelabel(context),
            ),
            AppGap.h10,
            ChangePasswordInAccountTextFormField(
              controller: _currentPasswordController,
              hintText: l10n.currentPassword,
              prefixIcon: Icons.lock,
              suffixIcon: isObscureText
                  ? Icons.visibility_off
                  : Icons.visibility_rounded,
              keyboardType: TextInputType.visiblePassword,
              obscureText: isObscureText,
              validator: (value) => _validateCurrentPassword(value, l10n),
            ),
            AppGap.h20,
            Text(l10n.newPassword, style: AppTextStyle.textStylelabel(context)),
            AppGap.h10,
            ChangePasswordInAccountTextFormField(
              controller: _newPasswordController,
              hintText: l10n.newPassword,
              prefixIcon: Icons.lock,
              suffixIcon: isObscureText
                  ? Icons.visibility_off
                  : Icons.visibility_rounded,
              keyboardType: TextInputType.visiblePassword,
              obscureText: isObscureText,
              validator: (value) => _validateNewPassword(value, l10n),
            ),
            AppGap.h20,
            Text(
              l10n.confirmPassword,
              style: AppTextStyle.textStylelabel(context),
            ),
            AppGap.h10,
            ChangePasswordInAccountTextFormField(
              controller: _confirmPasswordController,
              hintText: l10n.confirmPassword,
              prefixIcon: Icons.lock,
              suffixIcon: isObscureText
                  ? Icons.visibility_off
                  : Icons.visibility_rounded,
              keyboardType: TextInputType.visiblePassword,
              obscureText: isObscureText,
              validator: (value) => _validateConfirmPassword(value, l10n),
            ),
            AppGap.h10,
            ShowAndHidePassword(
              text: isObscureText ? l10n.showPassword : l10n.hidePassword,
              onPressed: () {
                setState(() {
                  isObscureText = !isObscureText;
                });
              },
            ),
            AppGap.h30,
            CustomElevatedButton(
              text: l10n.changePassword,
              onPressed: _submitForm,
              color: Theme.of(context).colorScheme.primary,
            ),
          ],
        ),
      ),
    );
  }
  // ---------------------------------------------------------------------------
  // Validation Methods
  // ---------------------------------------------------------------------------

  String? _validateCurrentPassword(String? value, AppLocalizations l10n) {
    dynamic password = CacheHelper.getData(key: Consts.kPasswordKye);
    if (value == null || value.trim().isEmpty) {
      return l10n.pleaseEnterPassword;
    }
    if (value.trim().length < 8) {
      return l10n.passwordMustBeAtLeast8Characters;
    }
    if (password != value) {
      return l10n.incorrectPassword;
    }

    return null;
  }

  String? _validateNewPassword(String? value, AppLocalizations l10n) {
    if (value == null || value.trim().isEmpty) {
      return l10n.pleaseEnterPassword;
    }
    if (value.trim().length < 8) {
      return l10n.passwordMustBeAtLeast8Characters;
    }
    return null;
  }

  String? _validateConfirmPassword(String? value, AppLocalizations l10n) {
    if (value == null || value.trim().isEmpty) {
      return l10n.pleaseEnterPassword;
    }

    if (_newPasswordController.text != value) {
      return l10n.passwordsDoNotMatch;
    }
    return null;
  }
}
