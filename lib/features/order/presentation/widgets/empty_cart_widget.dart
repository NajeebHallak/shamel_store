import 'package:flutter/material.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';

class EmptyCartWidget extends StatelessWidget {
  const EmptyCartWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 120.rW,
            color: colorScheme.outlineVariant,
          ),
          AppGap.h24,
          Text(
            'سلتك فارغة!',
            style: AppTextStyle.textStyleTitleBold(
              context,
            ).copyWith(fontSize: 24, color: colorScheme.onSurface),
          ),
          AppGap.h8,
          Text(
            'أضف بعض المنتجات الرائعة لتبدأ',
            style: AppTextStyle.textStylelabel(
              context,
            ).copyWith(color: colorScheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
