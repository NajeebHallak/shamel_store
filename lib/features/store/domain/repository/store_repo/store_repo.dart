import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/features/store/data/model/category_model/category_model.dart';
import 'package:al_attrash/features/store/data/model/prodyct_model/product_model.dart';
import 'package:dartz/dartz.dart';

abstract class StoreRepo {
  Future<Either<Failure, List<CategoryModel>>> fetchCategories();
  Future<Either<Failure, List<ProductModel>>> fetchProductsByCategoryId({
    required int categoryId,
  });

  Future<Either<Failure, ProductModel>> fetchProductDetails({
    required int productId,
  });
  // جلب جميع المنتجات (لتنفيذ البحث المحلي أو عرض المنتجات الشاملة)
  Future<Either<Failure, List<ProductModel>>> fetchAllProducts();

  /// جلب تفاصيل القسم والمنتجات التابعة له عن طريق categoryId
  Future<Either<Failure, CategoryModel>> fetchCategoryDetails({
    required num categoryId,
  });
}
