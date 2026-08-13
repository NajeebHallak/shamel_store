class UpdateOrderRequest {
  final int id;
  final int userId;
  final int orderStatus;
  final int paymentMethod;
  final double totalAmount;
  final List<UpdateOrderItemRequest> orderItems;

  UpdateOrderRequest({
    required this.id,
    required this.userId,
    required this.orderStatus,
    required this.paymentMethod,
    required this.totalAmount,
    required this.orderItems,
  });

  Map<String, dynamic> toJson() => {
    "id": id,
    "userId": userId,
    "orderStatus": orderStatus,
    "paymentMethod": paymentMethod,
    "totalAmount": totalAmount,
    "orderItems": orderItems.map((e) => e.toJson()).toList(),
  };
}

class UpdateOrderItemRequest {
  final int id;
  final int orderId;
  final int productId;
  final int quantity;
  final double unitPrice;
  final double discountValue;

  UpdateOrderItemRequest({
    required this.id,
    required this.orderId,
    required this.productId,
    required this.quantity,
    required this.unitPrice,
    required this.discountValue,
  });

  Map<String, dynamic> toJson() => {
    "id": id,
    "order_Id": orderId,
    "product_Id": productId,
    "quantity": quantity,
    "unitPrice": unitPrice,
    "discountValue": discountValue,
  };
}
