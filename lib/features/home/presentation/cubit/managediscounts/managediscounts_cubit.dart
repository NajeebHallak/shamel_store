import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/features/home/data/model/discount_model.dart';
import 'package:al_attrash/features/home/data/model/discount_request_model.dart';
import 'package:al_attrash/features/home/domain/repository/home_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:meta/meta.dart';

part 'managediscounts_state.dart';

class ManageDiscountsCubit extends Cubit<ManageDiscountsState> {
  final HomeRepo _homeRepo;

  ManageDiscountsCubit(this._homeRepo) : super(ManageDiscountsInitial());

  Future<void> addDiscount(DiscountRequestModel discount) async {
    emit(ManageDiscountsLoading());
    Either<Failure, DiscountModel> result = await _homeRepo.addDiscount(
      discount,
    );
    result.fold(
      (failure) => emit(ManageDiscountsFailure(failure.errorMassage)),
      (discountModel) => emit(AddDiscountSuccess(discountModel)),
    );
  }

  Future<void> updateDiscount(int id, DiscountRequestModel discount) async {
    emit(ManageDiscountsLoading());
    final result = await _homeRepo.updateDiscount(id, discount);
    result.fold(
      (failure) => emit(ManageDiscountsFailure(failure.errorMassage)),
      (_) => emit(UpdateDiscountSuccess()),
    );
  }

  Future<void> deleteDiscount(int id) async {
    emit(ManageDiscountsLoading());
    final result = await _homeRepo.deleteDiscount(id);
    result.fold(
      (failure) => emit(ManageDiscountsFailure(failure.errorMassage)),
      (_) => emit(DeleteDiscountSuccess()),
    );
  }
}
