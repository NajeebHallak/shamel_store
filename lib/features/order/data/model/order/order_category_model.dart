class OrderCategoryModel {
  final int? categoryId;
  final String? name;

  OrderCategoryModel({this.categoryId, this.name});

  factory OrderCategoryModel.fromJson(Map<String, dynamic> json) {
    return OrderCategoryModel(
      categoryId: json['category_ID'],
      name: json['name'],
    );
  }
}
