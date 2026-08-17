import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/features/store/data/model/category_model/category_model.dart';
import 'package:al_attrash/features/store/domain/repository/store_repo/store_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:meta/meta.dart';

part 'categorydetails_state.dart';

class CategoryDetailsCubit extends Cubit<CategoryDetailsState> {
  final StoreRepo storeRepo;

  CategoryDetailsCubit(this.storeRepo) : super(CategoryDetailsInitial());

  CategoryModel? currentCategory;

  Future<void> getCategoryDetails({required num categoryId}) async {
    emit(CategoryDetailsLoading());

    Either<Failure, CategoryModel> result = await storeRepo
        .fetchCategoryDetails(categoryId: categoryId);

    result.fold(
      (failure) {
        if (!isClosed) {
          emit(CategoryDetailsFailure(failure.errorMassage));
        }
      },
      (category) {
        currentCategory = category;
        if (!isClosed) {
          emit(CategoryDetailsSuccess(category));
        }
      },
    );
  }

  // داخل CategoryDetailsCubit
  Future<void> deleteCategory(num categoryId) async {
    emit(CategoryDetailsLoading());
    final result = await storeRepo.deleteCategory(categoryId: categoryId);
    result.fold(
      (failure) {
        if (!isClosed) emit(CategoryDetailsFailure(failure.errorMassage));
      },
      (_) {
        if (!isClosed) emit(DeleteDetailsCategorySuccess());
      }, // حالة جديدة تعود بها للشاشة الرئيسية
    );
  }
}
