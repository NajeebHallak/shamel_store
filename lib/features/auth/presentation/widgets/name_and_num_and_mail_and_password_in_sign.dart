import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/features/auth/data/model/sign_up_model.dart';
import 'package:al_attrash/features/auth/presentation/cubit/sign_up/sign_up_cubit.dart';
import 'package:al_attrash/features/auth/presentation/widgets/custom_text_form_fild.dart';
import 'package:al_attrash/features/auth/presentation/widgets/magical_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NameAndNumAndMailAndPasswordInSign extends StatefulWidget {
  const NameAndNumAndMailAndPasswordInSign({super.key});

  @override
  State<NameAndNumAndMailAndPasswordInSign> createState() =>
      _NameAndNumAndMailAndPasswordInSignState();
}

class _NameAndNumAndMailAndPasswordInSignState
    extends State<NameAndNumAndMailAndPasswordInSign> {
  final TextEditingController textPasswordController = TextEditingController();
  final TextEditingController textConfirmPasswordController =
      TextEditingController();
  final TextEditingController textEmailController = TextEditingController();
  final TextEditingController textFirstNameController = TextEditingController();
  final TextEditingController textLastNameController = TextEditingController();
  final TextEditingController textNumberController = TextEditingController();
  bool _isObscure = true;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  AutovalidateMode _autovalidateMode = AutovalidateMode.disabled;

  @override
  void dispose() {
    textPasswordController.dispose();
    textConfirmPasswordController.dispose(); // ✅ إصلاح Memory Leak
    textEmailController.dispose();
    textFirstNameController.dispose();
    textLastNameController.dispose();
    textNumberController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      String name = textFirstNameController.text.trim();
      String email = textEmailController.text.trim();
      String password = textPasswordController.text.trim();
      String confirmPassword = textConfirmPasswordController.text.trim();
      // ✅ إزالة التداخل وإضافة مسافة بين الاسم الأول والكنية
      String fullName =
          '${textFirstNameController.text.trim()} ${textLastNameController.text.trim()}';

      SignUpModel signUpModel = SignUpModel(
        userName: name,
        email: email,
        password: password,
        confirmPassword: confirmPassword,
        fullName: fullName,
      );
      BlocProvider.of<SignUpCubit>(context).getSignUp(signUpModel);
    } else {
      setState(() {
        _autovalidateMode = AutovalidateMode.always;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations l10n = AppLocalizations.of(context)!;
    return Form(
      key: _formKey,
      autovalidateMode: _autovalidateMode,
      child: Column(
        children: [
          // 👤 1. حقل الاسم الاول
          CustomTextFormField(
            controller: textFirstNameController,
            labelText: "Your First Name",
            prefixIcon: Icons.person,
            keyboardType: TextInputType.name,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return l10n.pleaseEnterName;
              }
              return null;
            },
          ),
          AppGap.h20,
          // 👤 2. حقل الكنية
          CustomTextFormField(
            controller: textLastNameController,
            labelText: "Your Last Name",
            prefixIcon: Icons.person,
            keyboardType: TextInputType.name,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return l10n.pleaseEnterName;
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
            suffixIcon: _isObscure ? Icons.visibility_off : Icons.visibility,
            onSuffixIconPressed: () {
              setState(() {
                _isObscure = !_isObscure;
              });
            },
            keyboardType: TextInputType.visiblePassword,
            obscureText: _isObscure,
            validator: (value) {
              final trimmedValue = value?.trim() ?? '';

              if (trimmedValue.isEmpty) {
                return l10n.pleaseEnterPassword;
              }
              if (trimmedValue.length < 6 || trimmedValue.length > 100) {
                return "password Length Invalid";
              }
              if (!RegExp(r'[A-Z]').hasMatch(trimmedValue)) {
                return "password Must Contain Uppercase";
              }
              if (!RegExp(r'[0-9]').hasMatch(trimmedValue)) {
                return "password Must Contain Number";
              }

              return null;
            },
          ),
          AppGap.h32,
          // 🔑 5. حقل تاكيد كلمة المرور
          CustomTextFormField(
            controller: textConfirmPasswordController,
            labelText: 'تاكيد كلمة المرور',
            prefixIcon: Icons.lock,
            suffixIcon: _isObscure ? Icons.visibility_off : Icons.visibility,
            onSuffixIconPressed: () {
              setState(() {
                _isObscure = !_isObscure;
              });
            },
            keyboardType: TextInputType.visiblePassword,
            obscureText: _isObscure,
            validator: (value) {
              final trimmedValue = value?.trim() ?? '';

              if (trimmedValue.isEmpty) {
                return l10n.pleaseEnterPassword;
              }

              // ✅ فحص مطابقة كلمة المرور المدخلة مع الكلمة الأصلية
              if (trimmedValue != textPasswordController.text.trim()) {
                return "Passwords do not match"; // كلمة المرور غير متطابقة
              }

              return null;
            },
          ),
          AppGap.h32,
          MagicalButton(text: l10n.signUp, onPressed: _submitForm),
        ],
      ),
    );
  }
}
