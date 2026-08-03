import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart' show AppTextStyle;
import 'package:al_attrash/core/utils/consts.dart';
import 'package:flutter/material.dart';

class ImageBranchSlide extends StatelessWidget {
  final String urlImage;
  const ImageBranchSlide({required this.urlImage});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: Consts.kBorderRadius,
        color: Theme.of(context).colorScheme.primaryContainer,
        image: DecorationImage(
          image: AssetImage(urlImage),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Colors.black.withValues(alpha: 0.3),
            BlendMode.darken,
          ),
          onError: (exception, stackTrace) {},
        ),
      ),
      child: Padding(
        padding: Consts.kPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              'فرع الراموسة',
              style: AppTextStyle.textStyleTitleBold(
                context,
              ).copyWith(color: Colors.white),
            ),
            AppGap.h4,
            Text(
              'نرحب بكم دائماً',
              style: AppTextStyle.textStyleButtonTitle(
                context,
              ).copyWith(color: Colors.white70),
            ),
            // فراغ أسفل النص لكي لا يغطيه مؤشر السلايدر
            AppGap.h16,
          ],
        ),
      ),
    );
  }
}
