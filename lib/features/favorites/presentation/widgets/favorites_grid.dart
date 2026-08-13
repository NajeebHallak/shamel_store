// import 'package:al_attrash/core/constants/app_responsive_constants.dart';
// import 'package:al_attrash/core/utils/consts.dart';
// import 'package:al_attrash/core/wigets/category_product_card.dart';
// import 'package:al_attrash/features/favorites/data/model/favorite_product_model.dart';
// import 'package:al_attrash/features/store/data/model/prodyct_model/product_model.dart';
// import 'package:flutter/material.dart';

// class FavoritesGrid extends StatelessWidget {
//   final List<FavoriteProductModel> favoriteProducts;

//   const FavoritesGrid({super.key, required this.favoriteProducts});

//   @override
//   Widget build(BuildContext context) {
//     final  ProductModel productModel;
//     return SliverPadding(
//       padding: Consts.kPadding,
//       sliver: SliverGrid(
//         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 2,
//           mainAxisSpacing: 16.rH,
//           crossAxisSpacing: 16.rW,
//           childAspectRatio: 0.62,
//         ),
//         delegate: SliverChildBuilderDelegate((context, index) {

//           return CategoryProductCard(productModel: );
//         }, childCount: favoriteProducts.length),
//       ),
//     );
//   }
// }
import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/wigets/category_product_card.dart';
import 'package:al_attrash/features/favorites/data/model/favorite_product_model.dart';
import 'package:al_attrash/features/store/data/model/prodyct_model/product_model.dart';
import 'package:flutter/material.dart';

// Extension تحويل من FavoriteProductModel إلى ProductModel
extension FavoriteProductMapper on FavoriteProductModel {
  ProductModel toProductModel() {
    return ProductModel(
      productId: productId,
      name: name,
      imageUrl: imageUrl,
      stockQuantity: stockQuantity,
      price: price,
      description: description,
      categoryId: categoryId,
    );
  }
}

class FavoritesGrid extends StatelessWidget {
  final List<FavoriteProductModel> favoriteProducts;

  const FavoritesGrid({super.key, required this.favoriteProducts});

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: Consts.kPadding,
      sliver: SliverGrid(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16.rH,
          crossAxisSpacing: 16.rW,
          childAspectRatio: 0.62,
        ),
        delegate: SliverChildBuilderDelegate((context, index) {
          final product = favoriteProducts[index].toProductModel();

          return CategoryProductCard(productModel: product);
        }, childCount: favoriteProducts.length),
      ),
    );
  }
}
