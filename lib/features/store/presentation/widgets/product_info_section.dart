import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/wigets/bloc_builder_product_card.dart';
import 'package:al_attrash/features/store/data/model/prodyct_model/product_model.dart';
import 'package:flutter/material.dart';

class ProductInfoSection extends StatelessWidget {
  final ProductModel product;

  const ProductInfoSection({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: Consts.kPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  product.name,
                  style: AppTextStyle.textStyleTitleBold(
                    context,
                  ).copyWith(fontSize: 24),
                ),
              ),
              // أيقونة المفضلة
              // Container(
              //   padding: EdgeInsets.all(8.rW),
              //   decoration: BoxDecoration(
              //     color: colorScheme.surfaceContainerHighest,
              //     shape: BoxShape.circle,
              //   ),
              //   child: Icon(
              //     Icons.favorite_border,
              //     color: colorScheme.primary,
              //     size: 24.rW,
              //   ),
              // ),
              BlocBuilderProductCard(
                productModel: product,
                colorScheme: colorScheme,
              ),
            ],
          ),
          AppGap.h8,
          Text(
            product.category!.name!,
            style: AppTextStyle.textStylelabel(
              context,
            ).copyWith(color: colorScheme.primary, fontWeight: FontWeight.bold),
          ),
          AppGap.h20,
          Text(
            'وصف المنتج',
            style: AppTextStyle.textStyleTitle(
              context,
            ).copyWith(fontWeight: FontWeight.bold),
          ),
          AppGap.h8,
          Text(
            product.description,
            style: AppTextStyle.textStylelabel(
              context,
            ).copyWith(color: colorScheme.onSurfaceVariant, height: 1.5),
          ),
        ],
      ),
    );
  }
}
