import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/features/order/data/model/order/order_model.dart';
import 'package:al_attrash/features/order/data/model/request/create_order_request.dart';
import 'package:al_attrash/features/order/data/model/request/update_order_request.dart';
import 'package:dartz/dartz.dart';

abstract class OrdersRepo {
  Future<Either<Failure, OrderModel>> addOrder(CreateOrderRequest request);
  Future<Either<Failure, Unit>> updateOrder(
    int orderId,
    UpdateOrderRequest request,
  );
  Future<Either<Failure, List<OrderModel>>> getOrdersByUserId();
  Future<Either<Failure, List<OrderModel>>> getAllOrders();
  Future<Either<Failure, Unit>> deleteOrder({required int orderId});
}
