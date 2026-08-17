import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/features/store/data/model/category_model/category_model.dart';
import 'package:al_attrash/features/store/domain/repository/store_repo/store_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:meta/meta.dart';

part 'manage_category_state.dart';

class ManageCategoryCubit extends Cubit<ManageCategoryState> {
  final StoreRepo storeRepo;

  ManageCategoryCubit(this.storeRepo) : super(ManageCategoryInitial());

  Future<void> addCategory({
    required String name,
    required String description,
  }) async {
    emit(ManageCategoryLoading());
    Either<Failure, CategoryModel> result = await storeRepo.addCategory(
      name: name,
      description: description,
    );

    if (isClosed) return;

    result.fold(
      (failure) {
        if (!isClosed) emit(ManageCategoryFailure(failure.errorMassage));
      },
      (category) {
        if (!isClosed) emit(AddCategorySuccess(category));
      },
    );
  }

  Future<void> updateCategory({
    required num categoryId,
    required String name,
    required String description,
  }) async {
    emit(ManageCategoryLoading());
    Either<Failure, Unit> result = await storeRepo.updateCategory(
      categoryId: categoryId,
      name: name,
      description: description,
    );

    if (isClosed) return;

    result.fold(
      (failure) {
        if (!isClosed) emit(ManageCategoryFailure(failure.errorMassage));
      },
      (_) {
        if (!isClosed) emit(UpdateCategorySuccess());
      },
    );
  }

  Future<void> deleteCategory({required num categoryId}) async {
    emit(ManageCategoryLoading());
    Either<Failure, Unit> result = await storeRepo.deleteCategory(
      categoryId: categoryId,
    );

    if (isClosed) return;

    result.fold(
      (failure) {
        if (!isClosed) emit(ManageCategoryFailure(failure.errorMassage));
      },
      (_) {
        if (!isClosed) emit(DeleteCategorySuccess());
      },
    );
  }
}
