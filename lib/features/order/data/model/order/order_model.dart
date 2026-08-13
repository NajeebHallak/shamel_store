import 'package:al_attrash/features/order/data/model/order/order_item_model.dart';
import 'package:al_attrash/features/order/data/model/order/user_model.dart';

class OrderModel {
  final int? id;
  final int? userId;
  final UserModel? user;
  final int? orderStatus;
  final double? totalAmount;
  final String? createdAt;
  final String? updateAt;
  final int? paymentMethod;
  final String? paymentDate;
  final List<OrderItemModel>? orderItems;

  OrderModel({
    this.id,
    this.userId,
    this.user,
    this.orderStatus,
    this.totalAmount,
    this.createdAt,
    this.updateAt,
    this.paymentMethod,
    this.paymentDate,
    this.orderItems,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'],
      userId: json['user_ID'] ?? json['userId'],
      user: json['user'] != null ? UserModel.fromJson(json['user']) : null,
      orderStatus: json['orderStatus'],
      totalAmount: (json['totalAmount'] as num?)?.toDouble(),
      createdAt: json['createdAt'],
      updateAt: json['updateAt'],
      paymentMethod: json['paymentMethod'],
      paymentDate: json['paymentDate'],
      orderItems: json['orderItems'] != null
          ? (json['orderItems'] as List)
                .map((e) => OrderItemModel.fromJson(e))
                .toList()
          : null,
    );
  }
}
