import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/features/setting/presentation/widgets/change_password_fields_section.dart';
import 'package:al_attrash/features/setting/presentation/widgets/page_header_tile.dart';
import 'package:flutter/material.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';

class ChangePasswordBody extends StatelessWidget {
  const ChangePasswordBody({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: Consts.kPadding,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [
            AppGap.h35,
            PageHeaderTile(
              icon: Icons.shield,
              textTitle: l10n.changePassword,
              textSubTitle: l10n.enterCurrentPasswordThenNewPassword,
            ),
            AppGap.h20,
            ChangePasswordFieldsSection(),
          ],
        ),
      ),
    );
  }
}
