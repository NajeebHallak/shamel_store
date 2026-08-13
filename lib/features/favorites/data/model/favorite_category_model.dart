class FavoriteCategoryModel {
  final int categoryId;
  final String name;

  FavoriteCategoryModel({required this.categoryId, required this.name});

  factory FavoriteCategoryModel.fromJson(Map<String, dynamic> json) {
    return FavoriteCategoryModel(
      categoryId: json['category_ID'] ?? json['categoryId'] ?? 0,
      name: json['name'] ?? '',
    );
  }
}
