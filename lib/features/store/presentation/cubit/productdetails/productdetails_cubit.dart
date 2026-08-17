import 'package:al_attrash/features/store/data/model/prodyct_model/product_model.dart';
import 'package:al_attrash/features/store/domain/repository/store_repo/store_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:meta/meta.dart';

import '../../../../../core/errors/failure.dart';

part 'productdetails_state.dart';

class ProductdetailsCubit extends Cubit<ProductdetailsState> {
  final StoreRepo storeRepo;

  ProductdetailsCubit(this.storeRepo) : super(ProductdetailsInitial());

  Future<void> fetchProductDetails({required int productId}) async {
    emit(ProductDetailsLoading());
    Either<Failure, ProductModel> result = await storeRepo.fetchProductDetails(
      productId: productId,
    );

    if (isClosed) return;

    result.fold(
      (failure) {
        if (!isClosed) emit(ProductDetailsFailure(failure.errorMassage));
      },
      (product) {
        if (!isClosed) emit(ProductDetailsSuccess(product));
      },
    );
  }

  Future<void> deleteProduct(int productId) async {
    if (!isClosed) emit(ProductDetailsLoading());

    Either<Failure, Unit> result = await storeRepo.deleteProduct(productId);

    if (isClosed) return;

    result.fold(
      (failure) => emit(ProductDetailsFailure(failure.errorMassage)),
      (_) => emit(DeleteProductSuccess()),
    );
  }
}
