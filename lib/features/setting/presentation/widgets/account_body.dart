import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/services/cache_helper.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/features/setting/presentation/widgets/account_info_tile.dart';
import 'package:al_attrash/core/wigets/custom_elevated_button.dart';
import 'package:al_attrash/features/setting/presentation/widgets/delete_account_show_dialog.dart';
import 'package:al_attrash/features/setting/presentation/widgets/page_header_tile.dart';
import 'package:al_attrash/features/setting/presentation/widgets/update_account_show_dialog.dart';
import 'package:flutter/material.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';

class AccountBody extends StatelessWidget {
  const AccountBody({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;

    return SingleChildScrollView(
      child: Padding(
        padding: Consts.kPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          // mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppGap.h35,
            PageHeaderTile(
              icon: Icons.person,
              textTitle: CacheHelper.getData(key: Consts.kNameKye),
              textSubTitle: CacheHelper.getData(key: Consts.kNumberKye),
            ),
            AppGap.h30,

            AccountInfoTile(
              thelabelText: l10n.theNameIs,
              theTitleText: CacheHelper.getData(key: Consts.kNameKye),
              icon: Icons.person,
            ),
            AppGap.h10,
            AccountInfoTile(
              thelabelText: l10n.theNumberIs,
              theTitleText: CacheHelper.getData(key: Consts.kNumberKye),
              icon: Icons.phone,
            ),
            AppGap.h10,
            AccountInfoTile(
              thelabelText: l10n.theEmailIs,
              theTitleText: CacheHelper.getData(key: Consts.kEmailKye),
              icon: Icons.email,
            ),

            AppGap.h35,
            CustomElevatedButton(
              color: Theme.of(context).colorScheme.primary,
              text: l10n.updateTheAccount,

              onPressed: () {
                UpdateAccountSowDialog.show(context, l10n);
              },
            ),
            AppGap.h10,
            CustomElevatedButton(
              color: Theme.of(context).colorScheme.secondary,
              text: l10n.deleteAccount,

              onPressed: () {
                DeleteAccounShowtDialog.show(l10n: l10n, context: context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
