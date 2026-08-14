import 'package:al_attrash/core/errors/failure.dart' show Failure;
import 'package:al_attrash/features/store/data/model/prodyct_model/product_model.dart';
import 'package:al_attrash/features/store/domain/repository/store_repo/store_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart' show Either;
import 'package:meta/meta.dart';

part 'feathred_product_state.dart';

class FeathredProductCubit extends Cubit<FeathredProductState> {
  FeathredProductCubit(this.storeRepo) : super(FeathredProductInitial());
  StoreRepo storeRepo;
  List<ProductModel> product = [];
  List<ProductModel> allProducts = [];

  /// جلب المنتجات حسب القسم
  Future<void> getProduct({required idCategody}) async {
    emit(FeathredProductLoadig());
    Either<Failure, List<ProductModel>> result = await storeRepo
        .fetchProductsByCategoryId(categoryId: idCategody);
    result.fold(
      (failure) {
        if (!isClosed) emit(FeathredProductFailure(failure.errorMassage));
      },
      (productModel) {
        product = productModel;
        if (!isClosed) emit(FeathredProductSuccess(product));
      },
    );
  }

  /// جلب جميع المنتجات
  Future<void> getAllProducts() async {
    emit(FetchAllProductsLoading());
    Either<Failure, List<ProductModel>> result = await storeRepo
        .fetchAllProducts();

    result.fold(
      (failure) {
        if (!isClosed) emit(FetchAllProductsFailure(failure.errorMassage));
      },
      (products) {
        allProducts = products;
        if (!isClosed) emit(FetchAllProductsSuccess(allProducts));
      },
    );
  }
}
