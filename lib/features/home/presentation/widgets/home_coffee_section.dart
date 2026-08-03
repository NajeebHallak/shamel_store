import 'package:al_attrash/features/home/presentation/widgets/ready_coffee_list.dart';
import 'package:al_attrash/features/home/presentation/widgets/custom_coffee_banner.dart';
import 'package:flutter/material.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';

class HomeCoffeeSection extends StatelessWidget {
  const HomeCoffeeSection({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppGap.h24,
        Padding(
          padding: Consts.kPadding,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                'ركن القهوة المختصة ',
                style: AppTextStyle.textStyleTitleBold(context),
              ),
            ],
          ),
        ),
        AppGap.h10,
        // زر اصنع قهوتك المخصص
        CustomCoffeeBanner(colorScheme: colorScheme),
        AppGap.h16,
        // قائمة القهوة الجاهزة
        ReadyCoffeeList(colorScheme: colorScheme),
      ],
    );
  }
}
