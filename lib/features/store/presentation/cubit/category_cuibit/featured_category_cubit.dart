import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/features/store/data/model/category_model/category_model.dart';
import 'package:al_attrash/features/store/domain/repository/store_repo/store_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

part 'featured_category_state.dart';

class FeaturedCategoryCuibit extends Cubit<FeaturedCategoryState> {
  FeaturedCategoryCuibit(this.storeRepo) : super(CategoryCuibitInitial());
  StoreRepo storeRepo;
  List<CategoryModel> category = [];

  Future<void> getCategory() async {
    emit(CategoryCuibitLoding());
    Either<Failure, List<CategoryModel>> result = await storeRepo
        .fetchCategories();
    result.fold(
      (failure) {
        if (!isClosed) emit(CategoryCuibitFailure(failure.errorMassage));
      },
      (categoryModel) {
        category = categoryModel;
        if (!isClosed)
          // 👈 إذا كانت البيانات قد جُلبت بنجاح مسبقاً، اخرج من الدالة ولا تكرر الطلب
          emit(CategoryCuibitSuccess(category));
      },
    );
  }
}
// 