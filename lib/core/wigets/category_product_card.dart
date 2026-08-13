// import 'package:al_attrash/core/constants/app_responsive_constants.dart';
// import 'package:al_attrash/core/router/app_page_name.dart';
// import 'package:al_attrash/core/utils/app_text_style.dart';
// import 'package:al_attrash/features/store/data/model/prodyct_model/product_model.dart';
// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';

// class CategoryProductCard extends StatelessWidget {
//   final ProductModel productModel;
//   const CategoryProductCard({super.key, t, required this.productModel});

//   // final Map<String, String> product;

//   @override
//   Widget build(BuildContext context) {
//     ColorScheme colorScheme = Theme.of(context).colorScheme;

//     return GestureDetector(
//       onTap: () {
//         GoRouter.of(
//           context,
//         ).push(AppPageName.productDetailsPage, extra: productModel.productId);
//       },
//       child: Container(
//         decoration: BoxDecoration(
//           color: colorScheme.surface, // خلفية البطاقة
//           borderRadius: BorderRadius.circular(20.rW),
//           border: Border.all(
//             color: colorScheme.primary.withValues(
//               alpha: 0.15,
//             ), // لون حواف واضح وجميل ومتناسق مع الثيم
//             width: 1.5.rW,
//           ),
//           boxShadow: [
//             BoxShadow(
//               color: colorScheme.primary.withValues(
//                 alpha: 0.06,
//               ), // ظل ناعم جداً بلون الثيم
//               blurRadius: 20,
//               spreadRadius: 0,
//               offset: const Offset(0, 8),
//             ),
//           ],
//         ),
//         padding: EdgeInsets.all(12.rW),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // صورة المنتج مع لمسة انحناء جذابة
//             Expanded(
//               child: Center(
//                 child: Hero(
//                   tag: UniqueKey().toString(),
//                   child: ClipRRect(
//                     borderRadius: BorderRadius.circular(14.rW),
//                     child: Image.network(
//                       productModel.imageUrl,
//                       fit: BoxFit.cover,
//                       width: double.infinity,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//             AppGap.h12,

//             // اسم المنتج
//             Text(
//               productModel.name,
//               style: AppTextStyle.textStyleTitle(context).copyWith(
//                 fontWeight: FontWeight.w800,
//                 color: colorScheme.onSurface,
//               ),
//               maxLines: 1,
//               overflow: TextOverflow.ellipsis,
//             ),
//             AppGap.h4,

//             // الفئة الفرعية (اسم القسم هنا كـ Placeholder)
//             Text(
//               productModel.category!.name!,
//               style: AppTextStyle.textStylelabel(context).copyWith(
//                 color: colorScheme.onSurfaceVariant,
//                 fontSize: 11,
//                 fontWeight: FontWeight.w500,
//               ),
//               maxLines: 1,
//               overflow: TextOverflow.ellipsis,
//             ),
//             AppGap.h10,

//             // السعر وأيقونة المفضلة
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 Text(
//                   "${productModel.price}",
//                   style: AppTextStyle.textStyleTitleBold(context).copyWith(
//                     color: colorScheme
//                         .primary, // السعر بلون الثيم الأساسي ليكون بارزاً
//                     fontSize: 16,
//                     fontWeight: FontWeight.w900,
//                   ),
//                 ),

//                 // زر المفضلة بتصميم عصري (Gradients + Shadow)
//                 Container(
//                   padding: EdgeInsets.all(8.rW),
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                       colors: [
//                         colorScheme.primary,
//                         colorScheme.primary.withValues(alpha: 0.7),
//                       ],
//                       begin: Alignment.topLeft,
//                       end: Alignment.bottomRight,
//                     ),
//                     shape: BoxShape.circle,
//                     boxShadow: [
//                       BoxShadow(
//                         color: colorScheme.primary.withValues(alpha: 0.3),
//                         blurRadius: 8,
//                         offset: const Offset(0, 4),
//                       ),
//                     ],
//                   ),
//                   child: Icon(
//                     Icons.favorite_rounded,
//                     color: colorScheme.onPrimary,
//                     size: 18.rW,
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/router/app_page_name.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/wigets/bloc_builder_product_card.dart';
import 'package:al_attrash/features/store/data/model/prodyct_model/product_model.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CategoryProductCard extends StatelessWidget {
  final ProductModel productModel;

  const CategoryProductCard({super.key, required this.productModel});

  @override
  Widget build(BuildContext context) {
    ColorScheme colorScheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: () {
        GoRouter.of(
          context,
        ).push(AppPageName.productDetailsPage, extra: productModel.productId);
      },
      child: Container(
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(20.rW),
          border: Border.all(
            color: colorScheme.primary.withValues(alpha: 0.15),
            width: 1.5.rW,
          ),
          boxShadow: [
            BoxShadow(
              color: colorScheme.primary.withValues(alpha: 0.06),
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
            // صورة المنتج
            Expanded(
              child: Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14.rW),
                  child: Image.network(
                    productModel.imageUrl,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    errorBuilder: (context, error, stackTrace) => Icon(
                      Icons.image_not_supported_rounded,
                      size: 40.rW,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
            ),
            AppGap.h12,

            // اسم المنتج
            Text(
              productModel.name,
              style: AppTextStyle.textStyleTitle(context).copyWith(
                fontWeight: FontWeight.w800,
                color: colorScheme.onSurface,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            AppGap.h4,

            // اسم القسم (مع فحص الحماية من الـ null)
            Text(
              productModel.category?.name ?? '',
              style: AppTextStyle.textStylelabel(context).copyWith(
                color: colorScheme.onSurfaceVariant,
                fontSize: 11,
                fontWeight: FontWeight.w500,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            AppGap.h10,

            // السعر وزر المفضلة
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "${productModel.price}",
                  style: AppTextStyle.textStyleTitleBold(context).copyWith(
                    color: colorScheme.primary,
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                  ),
                ),

                // 🌟 زر المفضلة التفاعلي مع الـ Cubit
                BlocBuilderProductCard(
                  productModel: productModel,
                  colorScheme: colorScheme,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
