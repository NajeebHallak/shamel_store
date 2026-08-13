import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/router/app_page_name.dart';
import 'package:al_attrash/core/services/cache_helper.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/wigets/custom_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DeleteAccountAlertDialog extends StatelessWidget {
  const DeleteAccountAlertDialog({
    super.key,
    required this.colorScheme,
    required this.l10n,
  });

  final ColorScheme colorScheme;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Row(
        children: [
          Icon(
            Icons.warning_amber_rounded,
            color: colorScheme.error,
            size: Consts.kSizedIconTitle,
          ),
          SizedBox(width: 8.rW),
          Text(
            l10n.deleteAccount,
            style: AppTextStyle.textStyleTitleBold(
              context,
            ).copyWith(color: colorScheme.error),
          ),
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppGap.h20,
          Text(
            // يمكنك إحالة النص للترجمة أو استخدام نص تحذيري مناسب
            l10n.areYouSureYouWantToDeleteAccount,
            style: AppTextStyle.textStyleTitle(context),
          ),
          AppGap.h20,
        ],
      ),

      actions: [
        // زر الإلغاء
        CustomElevatedButton(
          widthFactor: 0.34,
          text: l10n.cancel,
          onPressed: () => GoRouter.of(context).pop(),
          color: colorScheme.primary,
        ),

        CustomElevatedButton(
          widthFactor: 0.5,
          text: l10n.confirm,
          onPressed: () async {
            // await CacheHelper.removeData(key: Consts.kEmailKye);
            await CacheHelper.removeData(key: Consts.kNameKye);
            // await CacheHelper.removeData(key: Consts.kNumberKye);
            await CacheHelper.removeData(key: Consts.kPasswordKye);
            await CacheHelper.removeData(key: Consts.kTheToken);
            await CacheHelper.removeData(key: Consts.kTheUserId);
            await CacheHelper.removeData(key: Consts.kIsAdmin);
            GoRouter.of(context).go(AppPageName.logInPage);
          },
          color: colorScheme.error,
        ),
      ],
    );
  }
}
