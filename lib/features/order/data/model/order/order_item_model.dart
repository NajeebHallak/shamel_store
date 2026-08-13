import 'package:al_attrash/features/store/data/model/prodyct_model/product_model.dart';

class OrderItemModel {
  final int? id;
  final int? productId;
  final ProductModel? product;
  final double? unitPrice;
  final int? quantity;
  final double? discountValue;
  final double? totalPrice;

  OrderItemModel({
    this.id,
    this.productId,
    this.product,
    this.unitPrice,
    this.quantity,
    this.discountValue,
    this.totalPrice,
  });

  factory OrderItemModel.fromJson(Map<String, dynamic> json) {
    return OrderItemModel(
      id: json['id'],
      productId: json['product_ID'] ?? json['product_Id'],
      product: json['product'] != null
          ? ProductModel.fromJson(json['product'])
          : null,
      unitPrice: (json['unitPrice'] as num?)?.toDouble(),
      quantity: json['quantity'],
      discountValue: (json['discountValue'] as num?)?.toDouble(),
      totalPrice: (json['totalPrice'] as num?)?.toDouble(),
    );
  }
}
