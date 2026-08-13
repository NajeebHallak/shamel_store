class Product {
  num? productId;
  String? name;
  String? imageUrl;
  num? stockQuantity;
  num? price;
  dynamic seasonType;
  String? description;
  num? categoryId;
  dynamic category;
  dynamic favorites;
  List<dynamic>? productDiscounts;

  Product({
    this.productId,
    this.name,
    this.imageUrl,
    this.stockQuantity,
    this.price,
    this.seasonType,
    this.description,
    this.categoryId,
    this.category,
    this.favorites,
    this.productDiscounts,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    productId: json['product_ID'],
    name: json['name'] as String?,
    imageUrl: json['imageUrl'] as String?,
    stockQuantity: json['stockQuantity'],
    price: json['price'],
    seasonType: json['seasonType'] as dynamic,
    description: json['description'] as String?,
    categoryId: json['category_ID'],
    category: json['category'] as dynamic,
    favorites: json['favorites'] as dynamic,
    productDiscounts: json['productDiscounts'] as List<dynamic>?,
  );

  Map<String, dynamic> toJson() => {
    'product_ID': productId,
    'name': name,
    'imageUrl': imageUrl,
    'stockQuantity': stockQuantity,
    'price': price,
    'seasonType': seasonType,
    'description': description,
    'category_ID': categoryId,
    'category': category,
    'favorites': favorites,
    'productDiscounts': productDiscounts,
  };
}
