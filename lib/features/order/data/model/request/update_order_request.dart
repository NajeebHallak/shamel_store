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

  // 🟢 إضافة copyWith لتمكين تعديل الحقول (مثل userId) بسهولة
  UpdateOrderRequest copyWith({
    int? id,
    int? userId,
    int? orderStatus,
    int? paymentMethod,
    double? totalAmount,
    List<UpdateOrderItemRequest>? orderItems,
  }) {
    return UpdateOrderRequest(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      orderStatus: orderStatus ?? this.orderStatus,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      totalAmount: totalAmount ?? this.totalAmount,
      orderItems: orderItems ?? this.orderItems,
    );
  }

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

  // 🟢 إضافة copyWith الخاصة بعنصر الطلب
  UpdateOrderItemRequest copyWith({
    int? id,
    int? orderId,
    int? productId,
    int? quantity,
    double? unitPrice,
    double? discountValue,
  }) {
    return UpdateOrderItemRequest(
      id: id ?? this.id,
      orderId: orderId ?? this.orderId,
      productId: productId ?? this.productId,
      quantity: quantity ?? this.quantity,
      unitPrice: unitPrice ?? this.unitPrice,
      discountValue: discountValue ?? this.discountValue,
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "order_Id": orderId,
    "product_Id": productId,
    "quantity": quantity,
    "unitPrice": unitPrice,
    "discountValue": discountValue,
  };
}
