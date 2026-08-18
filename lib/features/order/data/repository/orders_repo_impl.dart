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

  OrdersRepoImpl(this.apiServer);
  // ميثود مساعدة لجلب التوكن عند كل طلب
  String get _token => CacheHelper.getData(key: Consts.kTheToken) ?? '';
  int get _userId {
    final rawData = CacheHelper.getData(key: Consts.kTheUserId);

    if (rawData == null) return 0;

    // 🟢 إذا كانت القيمة مخزنة كـ String قم بتحويلها إلى int
    if (rawData is String) {
      return int.tryParse(rawData) ?? 0;
    }

    // 🟢 إذا كانت مخزنة بالفعل كـ int
    if (rawData is int) {
      return rawData;
    }

    return 0;
  }

  @override
  Future<Either<Failure, OrderModel>> addOrder(
    CreateOrderRequest request,
  ) async {
    try {
      final finalRequest = request.copyWith(userId: _userId);
      // print('user id is ....... $_userId');

      Map<String, dynamic> theData = await apiServer.post(
        endpoint: 'Orders',
        body: finalRequest.toJson(),
        token: _token,
      );
      // 🟢 طباعة الـ Response في الـ Console لمعرفة ما يرجعه السيرفر بالضبط

      OrderModel orderModel = OrderModel.fromJson(theData);
      return Right(orderModel);
    } on DioException catch (e) {
      return left(ServerFailure.fromDioError(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<OrderModel>>> getOrdersByUserId() async {
    try {
      List<dynamic> response = await apiServer.get(
        endpoint: 'Orders/ByUser/$_userId',
        token: _token,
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
      final finalRequest = request.copyWith(userId: _userId);
      await apiServer.put(
        endpoint: 'Orders/$orderId',
        body: finalRequest.toJson(),
        token: _token,
      );
      return const Right(unit);
    } on DioException catch (error) {
      return left(ServerFailure.fromDioError(error));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteOrder({required int orderId}) async {
    try {
      await apiServer.delete(endpoint: 'Orders/$orderId', token: _token);

      return const Right(unit);
    } on DioException catch (e) {
      return Left(ServerFailure.fromDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<OrderModel>>> getAllOrders() async {
    try {
      final response = await apiServer.get(endpoint: 'Orders', token: _token);

      List<OrderModel> orders = (response as List)
          .map((e) => OrderModel.fromJson(e as Map<String, dynamic>))
          .toList();

      return Right(orders);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioError(e));
      }
      return Left(ServerFailure(e.toString()));
    }
  }
}
