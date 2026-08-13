import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/wigets/category_product_card.dart';
import 'package:al_attrash/features/store/data/model/prodyct_model/product_model.dart';
import 'package:flutter/material.dart';

class HomeSpecialOffersSection extends StatelessWidget {
  const HomeSpecialOffersSection({super.key});

  @override
  Widget build(BuildContext context) {
    final List<ProductModel> productsModel = [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: Consts.kPadding,
          child: Text(
            'العروض المميزة 🔥',
            style: AppTextStyle.textStyleTitleBold(context),
          ),
        ),
        AppGap.h12,
        SizedBox(
          height: 260.rH, // ارتفاع مناسب للبطاقة
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: Consts.kPadding,
            itemCount: productsModel.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.rW),
                child: SizedBox(
                  width: 160.rW, // عرض ثابت للبطاقة في القائمة الأفقية
                  child: CategoryProductCard(
                    productModel: productsModel[index],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
