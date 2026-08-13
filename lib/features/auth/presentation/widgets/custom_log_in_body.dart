import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/router/app_page_name.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/features/auth/presentation/widgets/email_and_password_in_log_in.dart';
import 'package:al_attrash/features/auth/presentation/widgets/glass_container.dart';
import 'package:al_attrash/features/auth/presentation/widgets/sign_up_or_log_in_prompt.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class CustomLogInBody extends StatelessWidget {
  final bool isLoad;
  const CustomLogInBody({super.key, required this.isLoad});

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
            constraints: BoxConstraints(maxWidth: 500.rW),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: Consts.kPadding,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // MagicalLogo(size: 220.rW),
                    AppGap.h20,
                    Text(
                      'مرحباً بك مجدداً!',
                      style: AppTextStyle.textStyleInLogInSignUpTitle(context),
                    ),
                    AppGap.h10,
                    Text(
                      'مرحبا بك في متجر الاطرش',
                      style: AppTextStyle.textStyleInLogInSignUp(context),
                    ),
                    AppGap.h32,

                    // Using the clean GlassContainer widget
                    GlassContainer(
                      child: Column(
                        children: [
                          EmailAndPasswordInLogIn(),

                          AppGap.h20,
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
