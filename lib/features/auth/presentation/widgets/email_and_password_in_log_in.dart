import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/features/auth/presentation/cubit/login/login_cubit.dart';
import 'package:al_attrash/features/auth/presentation/widgets/custom_forget_password.dart';
import 'package:al_attrash/features/auth/presentation/widgets/custom_text_form_fild.dart';
import 'package:al_attrash/features/auth/presentation/widgets/magical_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EmailAndPasswordInLogIn extends StatefulWidget {
  const EmailAndPasswordInLogIn({super.key});

  @override
  State<EmailAndPasswordInLogIn> createState() =>
      _EmailAndPasswordInLogInState();
}

class _EmailAndPasswordInLogInState extends State<EmailAndPasswordInLogIn> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  AutovalidateMode _autovalidateMode = AutovalidateMode.disabled;
  final TextEditingController textPasswordController = TextEditingController();

  final TextEditingController textFirstNameController = TextEditingController();
  final TextEditingController textLastNameController = TextEditingController();
  bool _isObscure = true;

  @override
  void dispose() {
    textPasswordController.dispose();
    textFirstNameController.dispose();
    textLastNameController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      // await CacheHelper.saveData(
      //   key: Consts.kEmailKye,
      //   value: textEmailController.text,
      // );
      // await CacheHelper.saveData(
      //   key: Consts.kPasswordKye,
      //   value: textPasswordController.text,
      // );
      // GoRouter.of(context).push(AppPageName.mainPage);
      String firstName = textFirstNameController.text.trim();
      String fullName = "${textFirstNameController.text.trim()}";
      String password = textPasswordController.text.trim();
      BlocProvider.of<LoginCubit>(
        context,
      ).getLogin(firstName, password, fullName);
    } else {
      setState(() {
        _autovalidateMode = AutovalidateMode.always;
      });
    }
  }

  // الكنترولر داخل StatelessWidget
  @override
  Widget build(BuildContext context) {
    AppLocalizations l10n = AppLocalizations.of(context)!;
    return Form(
      key: _formKey,
      autovalidateMode: _autovalidateMode,
      child: Column(
        children: [
          // 👤 1.  حقل الاسم الاول
          CustomTextFormField(
            controller: textFirstNameController,
            labelText: "Your First Name",
            prefixIcon:
                Icons.person, // تم تغيير الأيقونة إلى شخص بدلاً من إيميل
            keyboardType: TextInputType.name,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return l10n.pleaseEnterName;
              }
              return null;
            },
          ),
          AppGap.h20,
          // 👤 1. حقل الكنية
          CustomTextFormField(
            controller: textLastNameController,
            labelText: "Your Last Name",
            prefixIcon:
                Icons.person, // تم تغيير الأيقونة إلى شخص بدلاً من إيميل
            keyboardType: TextInputType.name,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return l10n.pleaseEnterName;
              }
              return null;
            },
          ),
          AppGap.h20,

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

              // 1. التأكد من أنها ليست فارغة
              if (trimmedValue.isEmpty) {
                return l10n.pleaseEnterPassword;
              }

              // 2. الطول بين 6 و 100 حرف
              if (trimmedValue.length < 6 || trimmedValue.length > 100) {
                return "password Length Invalid"; // مثلاً: "كلمة المرور يجب أن تكون بين 6 و 100 حرف"
              }

              // 3. تحتوي على حرف كبير واحد على الأقل (A-Z)
              if (!RegExp(r'[A-Z]').hasMatch(trimmedValue)) {
                return "password Must Contain Uppercase"; // مثلاً: "يجب أن تحتوي على حرف كبير واحد على الأقل"
              }

              // 4. تحتوي على رقم واحد على الأقل (0-9)
              if (!RegExp(r'[0-9]').hasMatch(trimmedValue)) {
                return "password Must Contain Number"; // مثلاً: "يجب أن تحتوي على رقم واحد على الأقل"
              }

              return null;
            },
          ),
          AppGap.h10,
          const CustomForgetPassword(),
          AppGap.h32,
          // CustoButton uses standard styling and responsiveness
          MagicalButton(text: l10n.logIn, onPressed: _submitForm),
        ],
      ),
    );
  }
}
