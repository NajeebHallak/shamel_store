import 'package:al_attrash/features/store/data/model/prodyct_model/product_model.dart';

class CategoryModel {
  num? categoryId;
  String? name;
  String? description;
  List<ProductModel>? products;
  List<dynamic>? categoryDiscounts;

  CategoryModel({
    this.categoryId,
    this.name,
    this.description,
    this.products,
    this.categoryDiscounts,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) => CategoryModel(
    categoryId: json['category_ID'],
    name: json['name'] as String?,
    description: json['description'] as String?,
    products: (json['products'] as List<dynamic>?)
        ?.map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
        .toList(),
    categoryDiscounts: json['categoryDiscounts'] as List<dynamic>?,
  );

  Map<String, dynamic> toJson() => {
    'category_ID': categoryId,
    'name': name,
    'description': description,
    'products': products?.map((e) => e.toJson()).toList(),
    'categoryDiscounts': categoryDiscounts,
  };
}
