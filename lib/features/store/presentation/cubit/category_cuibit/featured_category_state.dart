part of 'featured_category_cubit.dart';

@immutable
abstract class FeaturedCategoryState {}

class CategoryCuibitInitial extends FeaturedCategoryState {}

class CategoryCuibitLoding extends FeaturedCategoryState {}

class CategoryCuibitSuccess extends FeaturedCategoryState {
  final List<CategoryModel> categoryModel;
  CategoryCuibitSuccess(this.categoryModel);
}

class CategoryCuibitFailure extends FeaturedCategoryState {
  final errorMessage;
  CategoryCuibitFailure(this.errorMessage);
}
