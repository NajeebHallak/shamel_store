part of 'productdetails_cubit.dart';

@immutable
abstract class ProductdetailsState {}

class ProductdetailsInitial extends ProductdetailsState {}

class ProductDetailsLoading extends ProductdetailsState {}

class ProductDetailsSuccess extends ProductdetailsState {
  final ProductModel product;
  ProductDetailsSuccess(this.product);
}

class ProductDetailsFailure extends ProductdetailsState {
  final String errMessage;
  ProductDetailsFailure(this.errMessage);
}

class DeleteProductSuccess extends ProductdetailsState {}
