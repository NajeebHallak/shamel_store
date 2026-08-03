import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/router/app_page_name.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/features/auth/presentation/widgets/otp_verification_widget.dart';
import 'package:al_attrash/features/auth/presentation/widgets/sign_up_or_log_in_prompt.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';

class VerifyAccountBody extends StatelessWidget {
  const VerifyAccountBody({super.key});

  @override
  Widget build(BuildContext context) {
    AppLocalizations l10n = AppLocalizations.of(context)!;
    return SingleChildScrollView(
      child: Padding(
        padding: Consts.kPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: AppResponsive.h(20)),
            Text(
              l10n.verifyYourAccount,
              style: AppTextStyle.textStyleTitleBold(context),
            ),
            SizedBox(height: 45.rH),
            Icon(
              Icons.security,
              size: 45.rW,
              color: Theme.of(context).colorScheme.primary,
            ),
            SizedBox(height: 65.rH),

            Text(
              l10n.checkPhoneAndEnterCode,
              textAlign: TextAlign.center,
              style: AppTextStyle.textStylelabel(context),
            ),
            AppGap.h50,

            OtpVerificationWidget(
              onCompleted: (value) {
                print(value);
                GoRouter.of(context).push(AppPageName.mainPage);
              },
            ),
            AppGap.h20,
            SignUpOrLogInPrompt(
              firstText: l10n.codeIsMissing,
              secondText: l10n.sendAgain,
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}
