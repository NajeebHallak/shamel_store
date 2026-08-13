import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/features/auth/presentation/widgets/glass_container.dart';
import 'package:al_attrash/features/auth/presentation/widgets/name_and_num_and_mail_and_password_in_sign.dart';
import 'package:al_attrash/features/auth/presentation/widgets/sign_up_or_log_in_prompt.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class CustomSignUpBody extends StatelessWidget {
  final isLoad;
  const CustomSignUpBody({super.key, required this.isLoad});

  @override
  Widget build(BuildContext context) {
    AppLocalizations l10n = AppLocalizations.of(context)!;

    return ModalProgressHUD(
      inAsyncCall: isLoad,
      child: Theme(
        data: Theme.of(context).copyWith(
          brightness: Brightness.dark,
          colorScheme: Theme.of(context).colorScheme.copyWith(
            brightness: Brightness.dark,
            primary: Colors.white,
            onPrimary: Colors.black, // النص يظهر أسود على الزر الأبيض
            onSurface: Colors.white,
            primaryContainer: Colors.white.withValues(alpha: 0.1),
          ),
          textTheme: Theme.of(context).textTheme.apply(
            bodyColor: Colors.white,
            displayColor: Colors.white,
          ),
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: Consts.kPadding,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // const MagicalLogo(size: 220),
                    AppGap.h20,
                    Text(
                      'مرحباً بك في عالمنا!',
                      style: AppTextStyle.textStyleInLogInSignUpTitle(context),
                    ),
                    AppGap.h10,
                    Text(
                      'أنشئ حسابك واهلا وسهلا بك في متجر شامل',
                      style: AppTextStyle.textStyleInLogInSignUp(context),
                    ),
                    AppGap.h32,

                    // Clean Code: Using the extracted GlassContainer widget
                    GlassContainer(
                      child: Column(
                        children: [
                          NameAndNumAndMailAndPasswordInSign(),

                          AppGap.h20,
                          SignUpOrLogInPrompt(
                            firstText: l10n.alreadyHaveAccount,
                            secondText: l10n.logIn,
                            onTap: () {
                              GoRouter.of(context).pop();
                            },
                          ),
                        ],
                      ),
                    ),
                    AppGap.h32,
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
