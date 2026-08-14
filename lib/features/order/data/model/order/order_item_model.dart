class OrderItemModel {
  final int id;
  final int productId;
  final String productName;
  final String? productImage;
  final double unitPrice;
  final int quantity;
  final double discountValue;
  final double totalPrice;

  OrderItemModel({
    required this.id,
    required this.productId,
    required this.productName,
    this.productImage,
    required this.unitPrice,
    required this.quantity,
    required this.discountValue,
    required this.totalPrice,
  });

  factory OrderItemModel.fromJson(Map<String, dynamic> json) {
    // جلب كائن المنتج الداخلي لحماية التطبيق من الـ null
    final productMap = json['product'] as Map<String, dynamic>?;

    return OrderItemModel(
      id: json['id'] as int? ?? 0,
      productId:
          json['product_ID'] as int? ?? 0, // 👈 مطابقة للمسمى القادم product_ID
      productName: productMap != null
          ? (productMap['name'] as String? ?? '')
          : '',
      productImage: productMap != null
          ? productMap['imageUrl'] as String?
          : null,
      unitPrice: (json['unitPrice'] as num?)?.toDouble() ?? 0.0,
      quantity: json['quantity'] as int? ?? 0,
      discountValue: (json['discountValue'] as num?)?.toDouble() ?? 0.0,
      totalPrice: (json['totalPrice'] as num?)?.toDouble() ?? 0.0,
    );
  }
}
