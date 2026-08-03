import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:flutter/material.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';

class AccountInfoTile extends StatelessWidget {
  final String thelabelText;
  final String theTitleText;
  final IconData icon;
  const AccountInfoTile({
    super.key,

    required this.thelabelText,
    required this.theTitleText,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(thelabelText, style: AppTextStyle.textStylelabel(context)),
        AppGap.h20,
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Icon(
              icon,
              size: Consts.kSizedIcon,
              color: Theme.of(context).colorScheme.primary,
            ),
            SizedBox(width: 10.rW),
            Text(theTitleText, style: AppTextStyle.textStyleTitle(context)),
          ],
        ),
        Divider(
          color: Theme.of(context).colorScheme.outlineVariant,
          thickness: 1, // سمك الخط
          height: 24.rH, // المسافة الفاصلة أعلى وأسفل الخط
        ),
      ],
    );
  }
}
