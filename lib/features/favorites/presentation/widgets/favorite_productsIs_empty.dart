import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:flutter/material.dart';

class FavoriteProductsIsEmpty extends StatelessWidget {
  const FavoriteProductsIsEmpty({super.key, required this.colorScheme});

  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return SliverFillRemaining(
      hasScrollBody: false,
      child: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.rW),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 100.rW,
                height: 100.rW,
                decoration: BoxDecoration(
                  color: colorScheme.primary.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.favorite_border_rounded,
                  size: 50.rW,
                  color: colorScheme.primary,
                ),
              ),
              AppGap.h16,
              Text(
                'قائمة المفضلة فارغة 💔',
                style: AppTextStyle.textStyleTitleBold(
                  context,
                ).copyWith(fontSize: 18),
              ),
              AppGap.h8,
              Text(
                'لم تقم بإضافة أي منتجات إلى المفضلة بعد.\nاستكشف المنتجات وأضف ما يعجبك هنا!',
                textAlign: TextAlign.center,
                style: AppTextStyle.textStylelabel(context).copyWith(
                  color: colorScheme.onSurface.withValues(alpha: 0.6),
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
