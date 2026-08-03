import 'package:flutter/material.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';

class MakeCoffeeCardContent extends StatelessWidget {
  const MakeCoffeeCardContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'اصنع قهوتك بنفسك',
                style: AppTextStyle.textStyleTitleBold(
                  context,
                ).copyWith(color: Colors.white, fontSize: 20),
              ),
              AppGap.h8,
              Text(
                'اختر النكهة، الحجم، والسكر على ذوقك',
                style: AppTextStyle.textStylelabel(
                  context,
                ).copyWith(color: Colors.white70),
              ),
            ],
          ),
        ),
        Icon(
          Icons.arrow_forward_ios,
          color: Colors.white,
          size: Consts.kSizedIcon,
        ),
      ],
    );
  }
}
