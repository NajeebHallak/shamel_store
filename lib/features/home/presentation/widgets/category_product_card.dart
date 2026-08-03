import 'package:flutter/material.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';

class CategoryProductCard extends StatelessWidget {
  const CategoryProductCard({super.key, required this.product});

  final Map<String, String> product;

  @override
  Widget build(BuildContext context) {
    ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface, // خلفية البطاقة
        borderRadius: BorderRadius.circular(20.rW),
        border: Border.all(
          color: colorScheme.primaryContainer.withValues(alpha: 0.5),
          width: 1.rW,
        ),
        boxShadow: [
          BoxShadow(
            color: colorScheme.primary.withValues(
              alpha: 0.06,
            ), // ظل ناعم جداً بلون الثيم
            blurRadius: 20,
            spreadRadius: 0,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      padding: EdgeInsets.all(12.rW),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // صورة المنتج مع لمسة انحناء جذابة
          Expanded(
            child: Center(
              child: Hero(
                tag:
                    product['name'] ??
                    UniqueKey().toString(), // كإضافة مستقبلية للتنقل
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14.rW),
                  child: Image.network(
                    product['image']!,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
              ),
            ),
          ),
          AppGap.h12,

          // اسم المنتج
          Text(
            product['name']!,
            style: AppTextStyle.textStyleTitle(context).copyWith(
              fontWeight: FontWeight.w800,
              color: colorScheme.onSurface,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          AppGap.h4,

          // الفئة الفرعية (اسم القسم هنا كـ Placeholder)
          Text(
            product['category']!,
            style: AppTextStyle.textStylelabel(context).copyWith(
              color: colorScheme.onSurfaceVariant,
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          AppGap.h10,

          // السعر وأيقونة المفضلة
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                product['price']!,
                style: AppTextStyle.textStyleTitleBold(context).copyWith(
                  color: colorScheme
                      .primary, // السعر بلون الثيم الأساسي ليكون بارزاً
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                ),
              ),

              // زر المفضلة بتصميم عصري (Gradients + Shadow)
              Container(
                padding: EdgeInsets.all(8.rW),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      colorScheme.primary,
                      colorScheme.primary.withValues(alpha: 0.7),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: colorScheme.primary.withValues(alpha: 0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Icon(
                  Icons.favorite_rounded,
                  color: colorScheme.onPrimary,
                  size: 18.rW,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
