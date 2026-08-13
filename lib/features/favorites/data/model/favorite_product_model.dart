import 'package:al_attrash/features/favorites/data/model/favorite_category_model.dart';

class FavoriteProductModel {
  final int productId;
  final String name;
  final String imageUrl;
  final int stockQuantity;
  final double price;
  final String description;
  final int categoryId;
  final FavoriteCategoryModel? category;

  FavoriteProductModel({
    required this.productId,
    required this.name,
    required this.imageUrl,
    required this.stockQuantity,
    required this.price,
    required this.description,
    required this.categoryId,
    this.category,
  });

  factory FavoriteProductModel.fromJson(Map<String, dynamic> json) {
    return FavoriteProductModel(
      productId: json['product_ID'] ?? json['productId'] ?? 0,
      name: json['name'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      stockQuantity: json['stockQuantity'] ?? 0,
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      description: json['description'] ?? '',
      categoryId: json['category_ID'] ?? json['categoryId'] ?? 0,
      category: json['category'] != null
          ? FavoriteCategoryModel.fromJson(json['category'])
          : null,
    );
  }
}
