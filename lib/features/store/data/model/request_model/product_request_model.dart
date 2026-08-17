class ProductRequestModel {
  final int? productId;
  final String name;
  final String imageUrl;
  final int stockQuantity;
  final double price;
  final int seasonType;
  final String description;
  final int categoryId;

  ProductRequestModel({
    this.productId,
    required this.name,
    required this.imageUrl,
    required this.stockQuantity,
    required this.price,
    this.seasonType = 0,
    required this.description,
    required this.categoryId,
  });

  Map<String, dynamic> toJson() {
    return {
      // 'product_ID': productId ?? 0, // 👈 السيرفر يطلب product_ID بحسب الـ Swagger
      if (productId != null) 'product_ID': productId,
      'name': name,
      'imageUrl': imageUrl,
      'stockQuantity': stockQuantity,
      'price': price,
      'seasonType': seasonType,
      'description': description,
      'category_ID': categoryId,
    };
  }

  // إضافة دالة copyWith داخل ProductRequestModel
  ProductRequestModel copyWith({String? imageUrl}) {
    return ProductRequestModel(
      productId: productId,
      name: name,
      imageUrl: imageUrl ?? this.imageUrl,
      stockQuantity: stockQuantity,
      price: price,
      seasonType: seasonType,
      description: description,
      categoryId: categoryId,
    );
  }
}
