import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/features/auth/presentation/widgets/custom_phone_field.dart';
import 'package:al_attrash/features/auth/presentation/widgets/custom_text_form_fild.dart';
import 'package:flutter/material.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';

class NameAndNumAndMailAndPasswordInSign extends StatelessWidget {
  final TextEditingController textPasswordController;
  final TextEditingController textEmailController;
  final TextEditingController textNameController;
  final TextEditingController textNumberController;
  const NameAndNumAndMailAndPasswordInSign({
    super.key,
    required this.textPasswordController,
    required this.textEmailController,
    required this.textNameController,
    required this.textNumberController,
  });

  @override
  Widget build(BuildContext context) {
    AppLocalizations l10n = AppLocalizations.of(context)!;
    return Column(
      children: [
        // 👤 1. حقل الاسم
        CustomTextFormField(
          controller: textNameController,
          labelText: l10n.yourName,
          prefixIcon: Icons.person, // تم تغيير الأيقونة إلى شخص بدلاً من إيميل
          keyboardType: TextInputType.name,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return l10n.pleaseEnterName;
            }
            return null;
          },
        ),
        AppGap.h20,

        // 📱 2. حقل رقم الهاتف
        CustomPhoneField(
          controller: textNumberController,
          onChanged: (phone) {
            // يمكن استخدام قيمة الرقم هنا
          },
          validator: (phone) {
            if (phone == null || phone.number.trim().isEmpty) {
              return l10n.pleaseEnterNumber;
            }
            // فحص اكتمال الرقم بحسب طوله المعتمد
            if (phone.number.trim().length < 7) {
              return 'Please enter a complete phone number';
            }
            return null;
          },
        ),
        AppGap.h20,

        // 📧 3. حقل البريد الإلكتروني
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

        // 🔑 4. حقل كلمة المرور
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
        AppGap.h50,
      ],
    );
  }
}
