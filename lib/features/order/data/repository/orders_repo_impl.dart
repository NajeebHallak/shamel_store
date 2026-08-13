import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/core/services/api_server.dart';
import 'package:al_attrash/core/services/cache_helper.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/features/order/data/model/order/order_model.dart';
import 'package:al_attrash/features/order/data/model/request/create_order_request.dart';
import 'package:al_attrash/features/order/data/model/request/update_order_request.dart';
import 'package:al_attrash/features/order/domain/repository/orders_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class OrdersRepoImpl implements OrdersRepo {
  final ApiServer apiServer;
  final token = CacheHelper.getData(key: Consts.kTheToken) ?? '';

  OrdersRepoImpl(this.apiServer);
  @override
  Future<Either<Failure, OrderModel>> addOrder(
    CreateOrderRequest request,
  ) async {
    try {
      Map<String, dynamic> theData = await apiServer.post(
        endpoint: "Orders",
        theBody: request.toJson(),
        token: token,
      );
      OrderModel orderModel = OrderModel.fromJson(theData);
      return Right(orderModel);
    } on DioException catch (e) {
      return left(ServerFailure.fromDioError(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<OrderModel>>> getOrdersByUserId(
    int userId,
  ) async {
    try {
      List<dynamic> response = await apiServer.get(
        endpoint: 'Orders/ByUser/$userId',
        token: token,
      );
      List<OrderModel> orders = response
          .map((e) => OrderModel.fromJson(e))
          .toList();
      return Right(orders);
    } on DioException catch (e) {
      return left(ServerFailure.fromDioError(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> updateOrder(
    int orderId,
    UpdateOrderRequest request,
  ) async {
    try {
      await apiServer.put(
        endpoint: 'Orders/$orderId',
        body: request.toJson(),
        token: token,
      );
      return const Right(unit);
    } on DioException catch (error) {
      return left(ServerFailure.fromDioError(error));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }
}
