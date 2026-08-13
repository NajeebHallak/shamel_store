import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/features/favorites/data/model/favorite_product_model.dart';
import 'package:al_attrash/features/favorites/data/model/favorite_response_model.dart';
import 'package:dartz/dartz.dart';

abstract class FavoritesRepo {
  Future<Either<Failure, List<FavoriteProductModel>>> getFavorites();

  Future<Either<Failure, FavoriteResponseModel>> addToFavorites({
    required int productId,
  });

  Future<Either<Failure, void>> removeFromFavorites({required int productId});
}
