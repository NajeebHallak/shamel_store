import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/router/app_page_name.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/features/auth/presentation/widgets/otp_verification_widget.dart';
import 'package:al_attrash/features/auth/presentation/widgets/sign_up_or_log_in_prompt.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';

class VerifyCodeBody extends StatelessWidget {
  const VerifyCodeBody({super.key});

  @override
  Widget build(BuildContext context) {
    AppLocalizations l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: Consts.kPadding,
      child: Center(
        child: Container(
          padding: Consts.kPadding,
          width: AppResponsive.w(80),
          decoration: BoxDecoration(
            borderRadius: Consts.kBorderRadius,
            border: Border.all(color: Theme.of(context).colorScheme.primary),
          ),
          child: Column(
            // 🌟 هذه هي الإضافة السحرية للضغط العمودي حسب المحتوى فقط
            mainAxisSize: MainAxisSize.min,

            children: [
              Text(
                l10n.verifyCode,
                style: AppTextStyle.textStyleTitleBold(context),
              ),
              AppGap.h20,

              // تم إعطاء الأيقونة لون الـ primary لتتناسق مع الثيم
              Icon(
                Icons.security,
                size: 45.rW,
                color: Theme.of(context).colorScheme.primary,
              ),
              AppGap.h30,

              Text(
                l10n.checkPhoneAndEnterCode,
                textAlign: TextAlign.center,
                style: AppTextStyle.textStylelabel(context),
              ),
              AppGap.h20,

              OtpVerificationWidget(
                onCompleted: (value) {
                  print(value);
                  GoRouter.of(context).push(AppPageName.mainPage);
                },
              ),
              AppGap.h10,
              SignUpOrLogInPrompt(
                firstText: l10n.codeIsMissing,
                secondText: l10n.sendAgain,
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
