import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/core/services/api_server.dart';
import 'package:al_attrash/core/services/cache_helper.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/features/home/data/model/discount_model.dart';
import 'package:al_attrash/features/home/data/model/discount_request_model.dart';
import 'package:al_attrash/features/home/domain/repository/home_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class HomeRepoImpl implements HomeRepo {
  final ApiServer apiServer;

  HomeRepoImpl(this.apiServer);
  String get _token => CacheHelper.getData(key: Consts.kTheToken) ?? '';
  @override
  Future<Either<Failure, DiscountModel>> fetchDiscountById(
    int discountId,
  ) async {
    try {
      final response = await apiServer.get(
        endpoint: 'Discounts/$discountId',
        token: _token,
      );
      return right(DiscountModel.fromJson(response));
    } on DioException catch (e) {
      return left(ServerFailure.fromDioError(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<DiscountModel>>> fetchDiscounts() async {
    try {
      final response = await apiServer.get(
        endpoint: 'Discounts',
        token: _token,
      );

      List<DiscountModel> discounts = (response as List)
          .map((item) => DiscountModel.fromJson(item))
          .toList();

      return right(discounts);
    } on DioException catch (e) {
      return left(ServerFailure.fromDioError(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, DiscountModel>> addDiscount(
    DiscountRequestModel discount,
  ) async {
    try {
      final theData = await apiServer.post(
        endpoint: 'Discounts',
        theBody: discount.toJson(),
        token: _token,
      );
      DiscountModel discountModel = DiscountModel.fromJson(theData);
      return Right(discountModel);
    } on DioException catch (e) {
      return left(ServerFailure.fromDioError(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteDiscount(int discountId) async {
    try {
      await apiServer.delete(endpoint: 'Discounts/$discountId', token: _token);
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> updateDiscount(
    int dicountId,
    DiscountRequestModel discount,
  ) async {
    try {
      await apiServer.put(
        endpoint: 'Discounts/$dicountId',
        body: discount.toJson(),
        token: _token,
      );
      return const Right(unit);
    } on DioException catch (e) {
      return left(ServerFailure.fromDioError(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }
}
