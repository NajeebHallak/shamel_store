import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/router/app_page_name.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/features/main/presentation/cubit/main_layout_cubit.dart';
import 'package:al_attrash/features/setting/presentation/widgets/floating_custom_button.dart';
import 'package:al_attrash/features/setting/presentation/widgets/language_floating_custom_button.dart';
import 'package:al_attrash/features/setting/presentation/widgets/theme_floating_custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return SingleChildScrollView(
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 100.rH),
            Text(
              l10n.settings,
              style: AppTextStyle.textStyleTitleBold(context),
            ),
            SizedBox(height: 70.rH),
            FloatingCustomButton(
              icon: Icons.person,
              onPressed: () {
                GoRouter.of(context).push(AppPageName.accountPage);
              },
              text: l10n.myAccount,
            ),

            AppGap.h32,
            FloatingCustomButton(
              icon: Icons.lock_reset,
              onPressed: () {
                GoRouter.of(context).push(AppPageName.changePasswordPage);
              },
              text: l10n.changePassword,
            ),
            AppGap.h32,
            FloatingCustomButton(
              icon: Icons.favorite,
              onPressed: () {
                // BlocProvider.of<MainLayoutCubit>(context).onChangePage(3);
                BlocProvider.of<MainLayoutCubit>(context).emitChangePage(3);
              },
              text: l10n.favorites,
            ),
            AppGap.h32,
            const ThemeFloatingCustomButton(),
            AppGap.h32,
            const LanguageFloatingCustomButton(),
          ],
        ),
      ),
    );
  }
}
