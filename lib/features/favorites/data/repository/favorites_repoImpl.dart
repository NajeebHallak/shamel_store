import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/core/services/api_server.dart';
import 'package:al_attrash/core/services/cache_helper.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/features/favorites/data/model/favorite_product_model.dart';
import 'package:al_attrash/features/favorites/data/model/favorite_response_model.dart';
import 'package:al_attrash/features/favorites/domain/repository/favorites_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class FavoritesRepoImpl implements FavoritesRepo {
  final ApiServer apiServer;

  FavoritesRepoImpl(this.apiServer);
  String get _token => CacheHelper.getData(key: Consts.kTheToken) ?? '';
  @override
  Future<Either<Failure, FavoriteResponseModel>> addToFavorites({
    required int productId,
  }) async {
    try {
      Map<String, dynamic> data = await apiServer.post(
        endpoint: 'Favourites/Add',
        theBody: {'productId': productId},
        token: _token,
      );

      return right(FavoriteResponseModel.fromJson(data));
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioError(e));
      }
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<FavoriteProductModel>>> getFavorites() async {
    try {
      dynamic data = await apiServer.get(endpoint: 'Favourites', token: _token);

      List<FavoriteProductModel> favorites = (data as List)
          .map((item) => FavoriteProductModel.fromJson(item))
          .toList();

      return right(favorites);
    } on DioException catch (e) {
      // 💡 إذا أرجع السيرفر 404 لعدم وجود مفضلة، اعتبرها قائمة فارغة وليست Failure
      if (e.response?.statusCode == 404) {
        return right([]);
      }
      return left(ServerFailure.fromDioError(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> removeFromFavorites({
    required int productId,
  }) async {
    try {
      await apiServer.delete(
        endpoint: 'Favourites/Remove',
        theBody: {"productId": productId},
        token: _token,
      );

      return right(null);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioError(e));
      }
      return left(ServerFailure(e.toString()));
    }
  }
}
