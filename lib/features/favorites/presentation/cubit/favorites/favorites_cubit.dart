import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/features/favorites/data/model/favorite_product_model.dart';
import 'package:al_attrash/features/favorites/data/model/favorite_response_model.dart';
import 'package:al_attrash/features/favorites/domain/repository/favorites_repo.dart';
import 'package:al_attrash/features/favorites/presentation/cubit/favorites/favorites_state.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  final FavoritesRepo favoritesRepo;

  // الاحتفاظ بالقائمة محلياً لتحديث الـ UI فورياً (Optimistic Update)
  List<FavoriteProductModel> favoriteProducts = [];
  Set<int> favoriteIds = {};

  FavoritesCubit(this.favoritesRepo) : super(FavoritesInitial());

  /// 🟢 جلب قائمة المفضلة
  Future<void> fetchFavorites() async {
    emit(FavoritesLoading());
    Either<Failure, List<FavoriteProductModel>> result = await favoritesRepo
        .getFavorites();

    result.fold((failure) => emit(FavoritesFailure(failure.errorMassage)), (
      products,
    ) {
      favoriteProducts = products;
      favoriteIds = products.map((e) => e.productId).toSet();
      emit(FavoritesSuccess(favoriteProducts));
    });
  }

  /// 🔴/🟢 تبديل حالة المفضلة (إضافة أو حذف)
  Future<void> toggleFavorite({required int productId}) async {
    final isFav = favoriteIds.contains(productId);

    if (isFav) {
      await _removeFromFavorites(productId: productId);
    } else {
      await _addToFavorites(productId: productId);
    }
  }

  Future<void> _addToFavorites({required int productId}) async {
    emit(FavoriteActionLoading(productId));
    Either<Failure, FavoriteResponseModel> result = await favoritesRepo
        .addToFavorites(productId: productId);

    result.fold(
      (failure) => emit(FavoriteActionFailure(failure.errorMassage)),
      (response) {
        favoriteIds.add(productId);
        emit(
          FavoriteActionSuccess(
            message: response.message,
            productId: productId,
            isAdded: true,
          ),
        );
      },
    );
  }

  Future<void> _removeFromFavorites({required int productId}) async {
    emit(FavoriteActionLoading(productId));

    Either<Failure, void> result = await favoritesRepo.removeFromFavorites(
      productId: productId,
    );

    result.fold(
      (failure) => emit(FavoriteActionFailure(failure.errorMassage)),
      (_) {
        favoriteIds.remove(productId);
        favoriteProducts.removeWhere((item) => item.productId == productId);

        // emit واحد فقط يغني عن إعادة إطلاق القائمة
        emit(
          FavoriteActionSuccess(
            message: 'تم الحذف من المفضلة بنجاح',
            productId: productId,
            isAdded: false,
          ),
        );
      },
    );
  }

  /// دالة مساعدة لمعرفة هل المنتج مفضل أم لا بسرعة داخل البطاقات
  bool isFavorite(int productId) {
    return favoriteIds.contains(productId);
  }

  void getFavorites() {}
}
