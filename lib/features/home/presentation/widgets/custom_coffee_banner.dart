import 'package:al_attrash/features/home/presentation/widgets/coffee_customization_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';

class CustomCoffeeBanner extends StatelessWidget {
  const CustomCoffeeBanner({super.key, required this.colorScheme});

  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: Consts.kPadding,
      child: InkWell(
        borderRadius: Consts.kBorderRadius,
        onTap: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (context) => const CoffeeCustomizationBottomSheet(),
          );
        },
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16.rW, vertical: 24.rH),
          decoration: BoxDecoration(
            color: colorScheme.primary, // لون مميز
            borderRadius: Consts.kBorderRadius,
            boxShadow: [
              BoxShadow(
                color: colorScheme.primary.withValues(alpha: 0.3),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
            //
          ),
          child: Row(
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
          ),
        ),
      ),
    );
  }
}
