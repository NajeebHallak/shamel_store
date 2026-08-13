part of 'feathred_product_cubit.dart';

@immutable
abstract class FeathredProductState {}

class FeathredProductInitial extends FeathredProductState {}

class FeathredProductLoadig extends FeathredProductState {}

class FeathredProductSuccess extends FeathredProductState {
  final List<ProductModel> productModel;
  FeathredProductSuccess(this.productModel);
}

class FeathredProductFailure extends FeathredProductState {
  final String errorMessag;
  FeathredProductFailure(this.errorMessag);
}
