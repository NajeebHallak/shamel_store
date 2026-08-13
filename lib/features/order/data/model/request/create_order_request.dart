class CreateOrderRequest {
  final int userId;
  final int orderStatus;
  final int paymentMethod;
  final double totalAmount;
  final List<CreateOrderItemRequest> orderItems;

  CreateOrderRequest({
    required this.userId,
    required this.orderStatus,
    required this.paymentMethod,
    required this.totalAmount,
    required this.orderItems,
  });

  Map<String, dynamic> toJson() => {
    "user_ID": userId,
    "orderStatus": orderStatus,
    "paymentMethod": paymentMethod,
    "totalAmount": totalAmount,
    "orderItems": orderItems.map((e) => e.toJson()).toList(),
  };
}

class CreateOrderItemRequest {
  final int productId;
  final int quantity;
  final double unitPrice;

  CreateOrderItemRequest({
    required this.productId,
    required this.quantity,
    required this.unitPrice,
  });

  Map<String, dynamic> toJson() => {
    "product_ID": productId,
    "quantity": quantity,
    "unitPrice": unitPrice,
  };
}
