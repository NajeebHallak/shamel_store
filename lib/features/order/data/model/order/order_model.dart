import 'package:al_attrash/features/order/data/model/order/order_item_model.dart';

class OrderModel {
  final int id;
  final int userId;
  final String? userName;
  final String? userEmail;
  final int orderStatus;
  final double totalAmount;
  final String createdAt;
  final String? updateAt; // 🟢 Nullable لأن قيمته قادمة null
  final int paymentMethod;
  final String? paymentDate; // 🟢 Nullable لأن قيمته قادمة null
  final List<OrderItemModel> orderItems;

  OrderModel({
    required this.id,
    required this.userId,
    this.userName,
    this.userEmail,
    required this.orderStatus,
    required this.totalAmount,
    required this.createdAt,
    this.updateAt,
    required this.paymentMethod,
    this.paymentDate,
    required this.orderItems,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'] as int? ?? 0,
      userId: json['user_ID'] as int? ?? 0, // 👈 مطابقة للمسمى القادم user_ID
      userName: json['user'] != null ? json['user']['name'] as String? : null,
      userEmail: json['user'] != null ? json['user']['email'] as String? : null,
      orderStatus: json['orderStatus'] as int? ?? 0,
      totalAmount: (json['totalAmount'] as num?)?.toDouble() ?? 0.0,
      createdAt: json['createdAt'] as String? ?? '',
      updateAt: json['updateAt'] as String?,
      paymentMethod: json['paymentMethod'] as int? ?? 1,
      paymentDate: json['paymentDate'] as String?,
      orderItems: json['orderItems'] != null
          ? (json['orderItems'] as List)
                .map((e) => OrderItemModel.fromJson(e as Map<String, dynamic>))
                .toList()
          : [],
    );
  }
}
