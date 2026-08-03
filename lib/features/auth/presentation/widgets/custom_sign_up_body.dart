import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/router/app_page_name.dart';
import 'package:al_attrash/core/services/cache_helper.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/features/auth/presentation/widgets/custom_button.dart';
import 'package:al_attrash/features/auth/presentation/widgets/name_and_num_and_mail_and_password_in_sign.dart';
import 'package:al_attrash/features/auth/presentation/widgets/sign_up_or_log_in_prompt.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';

class CustomSignUpBody extends StatefulWidget {
  const CustomSignUpBody({super.key});

  @override
  State<CustomSignUpBody> createState() => _CustomSignUpBodyState();
}

class _CustomSignUpBodyState extends State<CustomSignUpBody> {
  final TextEditingController textPasswordController = TextEditingController();
  final TextEditingController textEmailController = TextEditingController();
  final TextEditingController textNameController = TextEditingController();
  final TextEditingController textNumberController = TextEditingController();
  @override
  void dispose() {
    // ⚠️ مهم جداً: إغلاق الكنترولر لتفادي تسريب الذاكرة (Memory Leak)
    textPasswordController.dispose();
    textEmailController.dispose();
    textNameController.dispose();
    textNumberController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      await CacheHelper.saveData(
        key: Consts.kEmailKye,
        value: textEmailController.text,
      );
      await CacheHelper.saveData(
        key: Consts.kPasswordKye,
        value: textPasswordController.text,
      );
      await CacheHelper.saveData(
        key: Consts.kNameKye,
        value: textNameController.text,
      );
      await CacheHelper.saveData(
        key: Consts.kNumberKye,
        value: textNumberController.text,
      );
      GoRouter.of(context).push(AppPageName.verifyAccountPage);
    } else {
      // 🌟 تفعيل الاستماع اللحظي وتحديث الشاشة عبر setState
      setState(() {
        _autovalidateMode =
            AutovalidateMode.always; // أو AutovalidateMode.onUserInteraction
      });
    }
  }

  // 🌟 إعلان المفتاح والمتغير هنا يضمن بقائهما أثناء Rebuild
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  AutovalidateMode _autovalidateMode = AutovalidateMode.disabled;
  @override
  Widget build(BuildContext context) {
    AppLocalizations l10n = AppLocalizations.of(context)!;
    return SingleChildScrollView(
      child: Form(
        key: _formKey,
        // 🌟 ربط حالة الفحص بمتغير الـ State
        autovalidateMode: _autovalidateMode,
        child: Padding(
          padding: Consts.kPadding,
          child: Column(
            children: [
              SizedBox(height: AppResponsive.h(20)),
              NameAndNumAndMailAndPasswordInSign(
                textPasswordController: textPasswordController,
                textEmailController: textEmailController,
                textNameController: textNameController,
                textNumberController: textNumberController,
              ),
              CustomButton(text: l10n.signUp, onPressed: _submitForm),
              AppGap.h10,
              SignUpOrLogInPrompt(
                firstText: l10n.alreadyHaveAccount,
                secondText: l10n.logIn,
                onTap: () {
                  GoRouter.of(context).pop();
                },
              ),
              AppGap.h35,
            ],
          ),
        ),
      ),
    );
  }
}
