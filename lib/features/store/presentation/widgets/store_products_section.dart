import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/wigets/category_product_card.dart';
import 'package:al_attrash/features/store/data/model/prodyct_model/product_model.dart';
import 'package:flutter/material.dart';

import '../../../../core/utils/app_text_style.dart';

class StoreProductsSection extends StatelessWidget {
  final List<ProductModel> productMoel;
  const StoreProductsSection({super.key, required this.productMoel});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: Consts.kPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            productMoel[0].category!.name!,
            style: AppTextStyle.textStyleTitleBold(context),
          ),
          AppGap.h20,
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: productMoel.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 16.rH,
              crossAxisSpacing: 16.rW,
              childAspectRatio: 0.62,
            ),
            itemBuilder: (context, index) {
              return CategoryProductCard(productModel: productMoel[index]);
            },
          ),
        ],
      ),
    );
  }
}
