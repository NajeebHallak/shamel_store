import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/features/home/data/model/discount_model.dart';
import 'package:al_attrash/features/home/data/model/discount_request_model.dart';
import 'package:dartz/dartz.dart';

abstract class HomeRepo {
  Future<Either<Failure, List<DiscountModel>>> fetchDiscounts();
  Future<Either<Failure, DiscountModel>> fetchDiscountById(int discountId);
  ///////////////////////
  Future<Either<Failure, DiscountModel>> addDiscount(
    DiscountRequestModel discount,
  );
  Future<Either<Failure, Unit>> updateDiscount(
    int id,
    DiscountRequestModel discount,
  );
  Future<Either<Failure, Unit>> deleteDiscount(int discountId);
}
