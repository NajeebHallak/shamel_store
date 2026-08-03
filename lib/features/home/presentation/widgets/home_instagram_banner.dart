import 'package:al_attrash/core/wigets/custom_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';

class HomeInstagramBanner extends StatelessWidget {
  const HomeInstagramBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: AppPaddings.screenPadding.horizontal / 2,
      ),
      padding: Consts.kPadding,
      decoration: BoxDecoration(
        borderRadius: Consts.kBorderRadius,
        gradient: const LinearGradient(
          colors: [Color(0xFF833AB4), Color(0xFFFD1D1D), Color(0xFFF56040)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(2.rW),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
                child: CircleAvatar(
                  radius: 20.rW,
                  backgroundImage: const AssetImage(
                    'assets/images/app_icon.png',
                  ),
                ),
              ),
              AppGap.w10,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Al_Atrash',
                      style: AppTextStyle.textStyleTitleBold(
                        context,
                      ).copyWith(color: Colors.white),
                    ),
                    Text(
                      'تابعنا لتربح معنا وتعرف أحدث العروض',
                      style: AppTextStyle.textStylelabel(
                        context,
                      ).copyWith(color: Colors.white70),
                    ),
                  ],
                ),
              ),
            ],
          ),
          AppGap.h16,

          AppGap.h16,
          SizedBox(
            width: double.infinity,
            child: CustomElevatedButton(
              text: 'تابعنا على إنستغرام',
              onPressed: () {},
              color: Theme.of(context).colorScheme.primary,
            ),
            // ElevatedButton(
            //   onPressed: () {},
            //   style: ElevatedButton.styleFrom(
            //     backgroundColor: Thmee,
            //     // foregroundColor: Colors.black,
            //     shape: RoundedRectangleBorder(
            //       borderRadius: Consts.kBorderRadius,
            //     ),
            //   ),
            //   child: Text(
            //     'تابعنا على إنستغرام',
            //     style: AppTextStyle.textStyleButtonTitle(context),
            //   ),
            // ),
          ),
        ],
      ),
    );
  }
}
