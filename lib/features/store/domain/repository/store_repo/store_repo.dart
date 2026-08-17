import 'dart:io';

import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/features/store/data/model/category_model/category_model.dart';
import 'package:al_attrash/features/store/data/model/prodyct_model/product_model.dart';
import 'package:al_attrash/features/store/data/model/request_model/product_request_model.dart';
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

  /// إضافة قسم جديد
  Future<Either<Failure, CategoryModel>> addCategory({
    required String name,
    required String description,
  });

  /// تعديل قسم حالي
  Future<Either<Failure, Unit>> updateCategory({
    required num categoryId,
    required String name,
    required String description,
  });

  /// حذف قسم
  Future<Either<Failure, Unit>> deleteCategory({required num categoryId});

  // 🛍️ عمليات إدارة المنتجات
  Future<Either<Failure, ProductModel>> addProduct({
    required ProductRequestModel productRequest,
  });

  Future<Either<Failure, Unit>> updateProduct({
    required int productId,
    required ProductRequestModel productRequest,
  });

  Future<Either<Failure, Unit>> deleteProduct(int productId);
  // دالة مخصصة لرفع الصورة وإرجاع رابطها فقط
  Future<Either<Failure, String>> uploadImage(File imageFile);
}
