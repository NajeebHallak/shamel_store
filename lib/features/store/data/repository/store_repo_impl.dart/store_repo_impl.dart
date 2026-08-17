import 'dart:io';

import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/core/services/api_server.dart';
import 'package:al_attrash/core/services/cache_helper.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/features/store/data/model/category_model/category_model.dart';
import 'package:al_attrash/features/store/data/model/prodyct_model/product_model.dart';
import 'package:al_attrash/features/store/data/model/request_model/product_request_model.dart';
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
      dynamic theData = await apiServer.get(
        endpoint: 'Products/ByCategory/$categoryId',
        token: _token,
      );

      // 1️⃣ التحقق من القيمة الفارغة أو نوع البيانات
      if (theData == null) {
        return right([]);
      }

      List<dynamic> listData = [];
      if (theData is List) {
        listData = theData;
      } else if (theData is Map && theData['data'] is List) {
        listData = theData['data'];
      } else {
        return right([]);
      }

      List<ProductModel> produtModel = listData
          .map((element) => ProductModel.fromJson(element))
          .toList();

      return right(produtModel);
    } on DioException catch (e) {
      // 2️⃣ معالجة أكواد 404 أو 204 كحالة نجاح بقائمة فارغة
      if (e.response?.statusCode == 404 || e.response?.statusCode == 204) {
        return right([]);
      }
      return left(ServerFailure.fromDioError(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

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

      if (data == null) return right([]);

      List<dynamic> listData = [];
      if (data is List) {
        listData = data;
      } else if (data is Map && data['data'] is List) {
        listData = data['data'];
      } else {
        return right([]);
      }

      List<ProductModel> products = listData
          .map((item) => ProductModel.fromJson(item))
          .toList();

      return right(products);
    } on DioException catch (e) {
      if (e.response?.statusCode == 404 || e.response?.statusCode == 204) {
        return right([]);
      }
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

  @override
  Future<Either<Failure, CategoryModel>> addCategory({
    required String name,
    required String description,
  }) async {
    try {
      final data = await apiServer.post(
        endpoint: 'Category',
        token: _token,
        body: {'category_ID': 0, 'name': name, 'description': description},
      );
      return right(CategoryModel.fromJson(data));
    } on DioException catch (e) {
      return left(ServerFailure.fromDioError(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteCategory({
    required num categoryId,
  }) async {
    try {
      await apiServer.delete(endpoint: 'Category/$categoryId', token: _token);
      return right(unit);
    } on DioException catch (e) {
      return left(ServerFailure.fromDioError(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> updateCategory({
    required num categoryId,
    required String name,
    required String description,
  }) async {
    try {
      await apiServer.put(
        endpoint: 'Category/$categoryId',
        token: _token,
        body: {
          'category_ID': categoryId,
          'name': name,
          'description': description,
        },
      );
      return right(unit);
    } on DioException catch (e) {
      return left(ServerFailure.fromDioError(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, ProductModel>> addProduct({
    required ProductRequestModel productRequest,
  }) async {
    try {
      final response = await apiServer.post(
        endpoint: 'Products',
        body: productRequest.toJson(),
        token: _token,
      );

      ProductModel product = ProductModel.fromJson(response);
      return Right(product);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioError(e));
      }
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteProduct(int productId) async {
    try {
      await apiServer.delete(endpoint: 'Products/$productId', token: _token);
      return const Right(unit);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioError(e));
      }
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> updateProduct({
    required int productId,
    required ProductRequestModel productRequest,
  }) async {
    try {
      await apiServer.put(
        endpoint: 'Products/$productId',
        body: productRequest.toJson(),
        token: _token,
      );

      return const Right(unit);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioError(e));
      }
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> uploadImage(File imageFile) async {
    try {
      String fileName = imageFile.path.split('/').last;

      FormData formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(
          imageFile.path,
          filename: fileName,
        ),
      });

      final response = await apiServer.postMultipart(
        endpoint: 'Products/UploadImage',
        formData: formData,
        token: _token,
      );

      // إذا كانت الاستجابة Map يحتوي على الرابط أو نص الرابط المباشر
      if (response is Map && response.containsKey('imageUrl')) {
        return Right(response['imageUrl']);
      } else if (response is Map && response.containsKey('url')) {
        return Right(response['url']);
      }

      return Right(response.toString());
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioError(e));
      }
      return Left(ServerFailure(e.toString()));
    }
  }
}
