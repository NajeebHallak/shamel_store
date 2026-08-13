import 'package:al_attrash/features/store/data/model/category_model/category_model.dart';

class ProductModel {
  final int productId;
  final String name;
  final String imageUrl;
  final int stockQuantity;
  final double price;
  final String description;
  final int categoryId;
  final CategoryModel? category;

  ProductModel({
    required this.productId,
    required this.name,
    required this.imageUrl,
    required this.stockQuantity,
    required this.price,
    required this.description,
    required this.categoryId,
    this.category,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      productId: (json['product_ID'] as num?)?.toInt() ?? 0,
      name: json['name'] as String? ?? '',
      imageUrl: json['imageUrl'] as String? ?? '',
      stockQuantity: (json['stockQuantity'] as num?)?.toInt() ?? 0,
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      description: json['description'] as String? ?? '',
      categoryId: (json['category_ID'] as num?)?.toInt() ?? 0,
      category: json['category'] != null
          ? CategoryModel.fromJson(json['category'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'product_ID': productId,
      'name': name,
      'imageUrl': imageUrl,
      'stockQuantity': stockQuantity,
      'price': price,
      'description': description,
      'category_ID': categoryId,
      if (category != null) 'category': category!.toJson(),
    };
  }
}
