class CreateOrderRequest {
  final int? userId;
  final int paymentMethod;
  final double totalAmount;
  final List<CreateOrderItemRequest> orderItems;

  CreateOrderRequest({
    this.userId,
    required this.paymentMethod,
    required this.totalAmount,
    required this.orderItems,
  });

  CreateOrderRequest copyWith({
    int? userId,
    int? paymentMethod,
    double? totalAmount,
    List<CreateOrderItemRequest>? orderItems,
  }) {
    return CreateOrderRequest(
      userId: userId ?? this.userId,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      totalAmount: totalAmount ?? this.totalAmount,
      orderItems: orderItems ?? this.orderItems,
    );
  }

  Map<String, dynamic> toJson() => {
    "userId": userId ?? 0,
    "paymentMethod": paymentMethod,
    "totalAmount": totalAmount,
    "orderItems": orderItems.map((e) => e.toJson()).toList(),
  };
}

class CreateOrderItemRequest {
  final int productId;
  final int quantity;
  final double unitPrice;
  final double discountValue;

  CreateOrderItemRequest({
    required this.productId,
    required this.quantity,
    required this.unitPrice,
    this.discountValue = 0.0,
  });

  CreateOrderItemRequest copyWith({
    int? productId,
    int? quantity,
    double? unitPrice,
    double? discountValue,
  }) {
    return CreateOrderItemRequest(
      productId: productId ?? this.productId,
      quantity: quantity ?? this.quantity,
      unitPrice: unitPrice ?? this.unitPrice,
      discountValue: discountValue ?? this.discountValue,
    );
  }

  Map<String, dynamic> toJson() => {
    "product_Id": productId,
    "quantity": quantity,
    "unitPrice": unitPrice,
    "discountValue": discountValue,
  };
}
