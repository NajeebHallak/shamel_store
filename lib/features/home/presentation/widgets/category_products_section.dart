import 'package:al_attrash/features/home/presentation/widgets/category_product_card.dart';
import 'package:flutter/material.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';

class CategoryProductsSection extends StatelessWidget {
  const CategoryProductsSection({super.key});

  @override
  Widget build(BuildContext context) {
    // بيانات تجريبية ثابتة مؤقتاً حتى يتم ربط الكيوبت
    const String selectedCategoryTitle = 'ماكينة الاسبريسو';
    const String dummyImage =
        'https://images.unsplash.com/photo-1510591509098-f4fdc6d0ff04?w=200';

    final products = List.generate(
      50,
      (index) => {
        'name': 'منتج $selectedCategoryTitle ${index + 1}',
        'category': selectedCategoryTitle,
        'price': '${(index + 1) * 5}.99 \$',
        'image': dummyImage,
      },
    );

    return Padding(
      padding: Consts.kPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppGap.h30,
          Text(
            'منتجات $selectedCategoryTitle',
            style: AppTextStyle.textStyleTitleBold(
              context,
            ).copyWith(fontSize: 20, fontWeight: FontWeight.w900),
          ),
          AppGap.h20,
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 50,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 16.rH,
              crossAxisSpacing: 16.rW,
              childAspectRatio: 0.62, // متناسق مع التصميم الطولي للبطاقة
            ),
            itemBuilder: (context, index) {
              final product = products[index];
              return CategoryProductCard(product: product);
            },
          ),
        ],
      ),
    );
  }
}
