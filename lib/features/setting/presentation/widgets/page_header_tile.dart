import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:flutter/material.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';

class PageHeaderTile extends StatelessWidget {
  final IconData icon;
  final String textTitle;
  final String textSubTitle;
  const PageHeaderTile({
    super.key,
    required this.icon,
    required this.textTitle,
    required this.textSubTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 45.rW,
          child: Icon(icon, size: Consts.kSizedIconTitle),
        ),
        AppGap.h10,
        Text(textTitle, style: AppTextStyle.textStyleTitleBold(context)),
        SizedBox(height: 5.rH),
        Text(
          textSubTitle,
          style: AppTextStyle.textStylelabel(context),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
