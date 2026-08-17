import 'dart:io';

import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/features/store/data/model/prodyct_model/product_model.dart';
import 'package:al_attrash/features/store/data/model/request_model/product_request_model.dart';
import 'package:al_attrash/features/store/domain/repository/store_repo/store_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:meta/meta.dart';

part 'manage_product_state.dart';

class ManageProductCubit extends Cubit<ManageProductState> {
  final StoreRepo storeRepo;

  ManageProductCubit(this.storeRepo) : super(ManageProductInitial());

  Future<void> addProduct(ProductRequestModel request, File? imageFile) async {
    if (!isClosed) emit(ManageProductLoading());

    String finalImageUrl = request.imageUrl;

    // 1. رفع الصورة أولاً إذا تم اختيار ملف من الجهاز
    if (imageFile != null) {
      Either<Failure, String> uploadResult = await storeRepo.uploadImage(
        imageFile,
      );

      bool uploadFailed = false;
      uploadResult.fold(
        (failure) {
          uploadFailed = true;
          if (!isClosed) emit(ManageProductFailure(failure.errorMassage));
        },
        (uploadedUrl) {
          finalImageUrl = uploadedUrl;
        },
      );

      if (uploadFailed) return;
    }

    // 2. تحديث الموديل برابط الصورة الجديد وإرساله كـ JSON
    final updatedRequest = request.copyWith(imageUrl: finalImageUrl);

    Either<Failure, ProductModel> result = await storeRepo.addProduct(
      productRequest: updatedRequest,
    );

    if (isClosed) return;

    result.fold(
      (failure) => emit(ManageProductFailure(failure.errorMassage)),
      (product) => emit(AddProductSuccess(product)),
    );
  }

  Future<void> updateProduct(
    int productId,
    ProductRequestModel request,
    File? imageFile,
  ) async {
    if (!isClosed) emit(ManageProductLoading());

    String finalImageUrl = request.imageUrl;

    // 1. رفع الصورة الجديدة فقط إذا اختار المستخدم ملف جديد أثناء التعديل
    if (imageFile != null) {
      Either<Failure, String> uploadResult = await storeRepo.uploadImage(
        imageFile,
      );

      bool uploadFailed = false;
      uploadResult.fold(
        (failure) {
          uploadFailed = true;
          if (!isClosed) emit(ManageProductFailure(failure.errorMassage));
        },
        (uploadedUrl) {
          finalImageUrl = uploadedUrl;
        },
      );

      if (uploadFailed) return;
    }

    // 2. إرسال طلب التعديل برابط الصورة النهائي (إما الجديد أو القديم)
    final updatedRequest = request.copyWith(imageUrl: finalImageUrl);

    Either<Failure, Unit> result = await storeRepo.updateProduct(
      productId: productId,
      productRequest: updatedRequest,
    );

    if (isClosed) return;

    result.fold(
      (failure) => emit(ManageProductFailure(failure.errorMassage)),
      (_) => emit(UpdateProductSuccess()),
    );
  }

  Future<void> deleteProduct(int productId) async {
    if (!isClosed) emit(ManageProductLoading());

    Either<Failure, Unit> result = await storeRepo.deleteProduct(productId);

    if (isClosed) return;

    result.fold(
      (failure) => emit(ManageProductFailure(failure.errorMassage)),
      (_) => emit(DeleteProductSuccess()),
    );
  }
}
