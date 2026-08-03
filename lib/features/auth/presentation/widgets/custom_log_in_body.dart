import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/router/app_page_name.dart';
import 'package:al_attrash/core/services/cache_helper.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/features/auth/presentation/widgets/custom_button.dart';
import 'package:al_attrash/features/auth/presentation/widgets/custom_forget_password.dart';
import 'package:al_attrash/features/auth/presentation/widgets/email_and_password_in_log_in.dart';
import 'package:al_attrash/features/auth/presentation/widgets/sign_up_or_log_in_prompt.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';

// 🌟 تم التحويل إلى StatefulWidget
class CustomLogInBody extends StatefulWidget {
  const CustomLogInBody({super.key});

  @override
  State<CustomLogInBody> createState() => _CustomLogInBodyState();
}

class _CustomLogInBodyState extends State<CustomLogInBody> {
  // 🌟 إعلان المفتاح والمتغير هنا يضمن بقائهما أثناء Rebuild
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  AutovalidateMode _autovalidateMode = AutovalidateMode.disabled;
  final TextEditingController textPasswordController = TextEditingController();
  final TextEditingController textEmailController = TextEditingController();
  @override
  void dispose() {
    // ⚠️ مهم جداً: إغلاق الكنترولر لتفادي تسريب الذاكرة (Memory Leak)
    textPasswordController.dispose();
    textEmailController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      await CacheHelper.saveData(
        key: Consts.kPasswordKye,
        value: textPasswordController.text,
      );
      await CacheHelper.saveData(
        key: Consts.kEmailKye,
        value: textEmailController.text,
      );
      GoRouter.of(context).push(AppPageName.mainPage);
    } else {
      // 🌟 تفعيل الاستماع اللحظي وتحديث الشاشة عبر setState
      setState(() {
        _autovalidateMode =
            AutovalidateMode.always; // أو AutovalidateMode.onUserInteraction
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations l10n = AppLocalizations.of(context)!;
    return SingleChildScrollView(
      child: Padding(
        padding: Consts.kPadding,
        child: Form(
          key: _formKey,
          // 🌟 ربط حالة الفحص بمتغير الـ State
          autovalidateMode: _autovalidateMode,
          child: Column(
            children: [
              SizedBox(height: AppResponsive.h(30)),

              EmailAndPasswordInLogIn(
                textEmailController: textEmailController,
                textPasswordController: textPasswordController,
              ),

              const CustomForgetPassword(),
              AppGap.h50,

              CustomButton(text: l10n.logIn, onPressed: _submitForm),
              AppGap.h10,

              SignUpOrLogInPrompt(
                firstText: l10n.dontHaveAccount,
                secondText: l10n.signUp,
                onTap: () {
                  GoRouter.of(context).push(AppPageName.signUpPage);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
