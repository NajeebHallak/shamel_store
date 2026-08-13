part of 'searchproduct_cubit.dart';

@immutable
abstract class SearchproductState {}

class SearchproductInitial extends SearchproductState {}

class SearchProductLoading extends SearchproductState {}

class SearchProductSuccess extends SearchproductState {
  final List<ProductModel> products;
  SearchProductSuccess(this.products);
}

class SearchProductFailure extends SearchproductState {
  final String errMessage;
  SearchProductFailure(this.errMessage);
}
