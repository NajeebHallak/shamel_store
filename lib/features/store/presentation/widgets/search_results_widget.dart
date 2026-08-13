import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/wigets/category_product_card.dart';
import 'package:al_attrash/features/store/data/model/prodyct_model/product_model.dart';
import 'package:flutter/material.dart';

class SearchResultsWidget extends StatelessWidget {
  final List<ProductModel> productModel;
  const SearchResultsWidget({super.key, required this.productModel});

  @override
  Widget build(BuildContext context) {
    // 🟢 التعامل مع حالة عدم وجود نتائج للبحث
    if (productModel.isEmpty) {
      return const Center(child: Text('لا توجد نتائج تطابق بحثك'));
    }

    return GridView.builder(
      padding: Consts.kPadding,
      // 🟢 ربط العدد بطول القائمة الفعلي ديناميكياً
      itemCount: productModel.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16.rH,
        crossAxisSpacing: 16.rW,
        childAspectRatio: 0.62,
      ),
      itemBuilder: (context, index) {
        return CategoryProductCard(productModel: productModel[index]);
      },
    );
  }
}
