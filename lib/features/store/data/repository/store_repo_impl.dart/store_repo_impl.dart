import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/core/services/api_server.dart';
import 'package:al_attrash/core/services/cache_helper.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/features/store/data/model/category_model/category_model.dart';
import 'package:al_attrash/features/store/data/model/prodyct_model/product_model.dart';
import 'package:al_attrash/features/store/domain/repository/store_repo/store_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class StoreRepoImpl implements StoreRepo {
  ApiServer apiServer;

  StoreRepoImpl(this.apiServer);
  String get _token => CacheHelper.getData(key: Consts.kTheToken) ?? '';
  @override
  Future<Either<Failure, List<CategoryModel>>> fetchCategories() async {
    try {
      List<dynamic> theData = await apiServer.get(
        endpoint: 'Category',
        token: _token,
      );

      List<CategoryModel> categoryModel = [];
      for (var element in theData) {
        categoryModel.add(CategoryModel.fromJson(element));
      }

      return right(categoryModel);
    } on DioException catch (e) {
      return left(ServerFailure.fromDioError(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ProductModel>>> fetchProductsByCategoryId({
    required int categoryId,
  }) async {
    try {
      List<dynamic> theData = await apiServer.get(
        endpoint: 'Products/ByCategory/$categoryId',
        token: _token,
      );
      List<ProductModel> produtModel = [];
      for (var element in theData) {
        produtModel.add(ProductModel.fromJson(element));
      }
      return right(produtModel);
    } on DioException catch (e) {
      return left(ServerFailure.fromDioError(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  /////////////////
  @override
  Future<Either<Failure, ProductModel>> fetchProductDetails({
    required int productId,
  }) async {
    try {
      dynamic data = await apiServer.get(
        endpoint: 'Products/$productId',
        token: _token,
      );
      ProductModel product = ProductModel.fromJson(data);
      return right(product);
    } on DioException catch (e) {
      return left(ServerFailure.fromDioError(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ProductModel>>> fetchAllProducts() async {
    try {
      dynamic data = await apiServer.get(endpoint: 'Products', token: _token);
      List<ProductModel> products = (data as List)
          .map((item) => ProductModel.fromJson(item))
          .toList();
      return right(products);
    } on DioException catch (e) {
      return left(ServerFailure.fromDioError(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, CategoryModel>> fetchCategoryDetails({
    required num categoryId,
  }) async {
    try {
      final data = await apiServer.get(
        endpoint:
            'Category/$categoryId', // Endpoint: http://ecommercewask.runasp.net/api/Category/{categoryId}
        token: _token,
      );
      CategoryModel categoryModel = CategoryModel.fromJson(data);
      return right(categoryModel);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioError(e));
      }
      return left(ServerFailure(e.toString()));
    }
  }
}
