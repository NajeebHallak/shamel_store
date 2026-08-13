import 'package:al_attrash/features/store/data/model/prodyct_model/product_model.dart';
import 'package:al_attrash/features/store/domain/repository/store_repo/store_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:meta/meta.dart';

import '../../../../../core/errors/failure.dart';

part 'searchproduct_state.dart';

class SearchproductCubit extends Cubit<SearchproductState> {
  final StoreRepo storeRepo;
  List<ProductModel> _allProducts = [];

  SearchproductCubit(this.storeRepo) : super(SearchproductInitial());

  /// تحميل جميع المنتجات مرة واحدة للبحث المباشر
  Future<void> loadAllProductsForSearch() async {
    emit(SearchProductLoading());
    Either<Failure, List<ProductModel>> result = await storeRepo
        .fetchAllProducts();

    if (isClosed) return;

    result.fold(
      (failure) {
        if (!isClosed) emit(SearchProductFailure(failure.errorMassage));
      },
      (products) {
        _allProducts = products;

        if (!isClosed) emit(SearchProductSuccess(_allProducts));
      },
    );
  }

  // // /// الفلترة المحلية حسب الاسم أو الوصف
  // void searchProducts(String query) {
  //   if (query.trim().isEmpty) {
  //     emit(SearchProductSuccess(_allProducts));
  //     return;
  //   }

  //   final filteredProducts = _allProducts.where((product) {
  //     final nameMatches = product.name.toLowerCase().contains(
  //       query.toLowerCase(),
  //     );
  //     final descMatches = product.description.toLowerCase().contains(
  //       query.toLowerCase(),
  //     );
  //     return nameMatches || descMatches;
  //   }).toList();

  //   emit(SearchProductSuccess(filteredProducts));
  // }
}
