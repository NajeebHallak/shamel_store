import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/router/app_page_name.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/features/auth/presentation/widgets/custom_button.dart';
import 'package:al_attrash/features/auth/presentation/widgets/custom_text_form_fild.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';

class ForgetPasswordBody extends StatelessWidget {
  const ForgetPasswordBody({super.key});

  @override
  Widget build(BuildContext context) {
    AppLocalizations l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: Consts.kPadding,

      child: Center(
        child: Container(
          padding: Consts.kPadding,
          width: AppResponsive.setWidth(80),
          decoration: BoxDecoration(
            borderRadius: Consts.kBorderRadius,

            border: Border.all(color: Theme.of(context).colorScheme.primary),
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                l10n.resetPassword,
                style: AppTextStyle.textStyleTitleBold(context),
              ),
              AppGap.h10,
              Text(
                l10n.enterPhoneNumber,
                style: AppTextStyle.textStylelabel(context),
              ),
              SizedBox(height: 45.rH),
              CustomTextFormField(
                labelText: l10n.phoneNumber,
                prefixIcon: Icons.phone,
              ),
              AppGap.h20,
              CustomButton(
                text: l10n.sendCode,
                onPressed: () {
                  GoRouter.of(context).push(AppPageName.verifyCodePage);
                },
              ),
              AppGap.h20,
            ],
          ),
        ),
      ),
    );
  }
}
