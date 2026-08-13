import 'package:al_attrash/features/store/data/model/category_model/category_model.dart';

class OrderProductModel {
  final int? productId;
  final String? name;
  final String? imageUrl;
  final int? stockQuantity;
  final double? price;
  final String? description;
  final int? categoryId;
  final CategoryModel? category;

  OrderProductModel({
    this.productId,
    this.name,
    this.imageUrl,
    this.stockQuantity,
    this.price,
    this.description,
    this.categoryId,
    this.category,
  });

  factory OrderProductModel.fromJson(Map<String, dynamic> json) {
    return OrderProductModel(
      productId: json['product_ID'],
      name: json['name'],
      imageUrl: json['imageUrl'],
      stockQuantity: json['stockQuantity'],
      price: (json['price'] as num?)?.toDouble(),
      description: json['description'],
      categoryId: json['category_ID'],
      category: json['category'] != null
          ? CategoryModel.fromJson(json['category'])
          : null,
    );
  }
}
