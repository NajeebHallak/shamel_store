part of 'add_order_cubit.dart';

@immutable
abstract class AddOrderState {}

class AddOrderInitial extends AddOrderState {}

class AddOrderLoadingState extends AddOrderState {}

class AddOrderSuccessState extends AddOrderState {
  final OrderModel order;
  AddOrderSuccessState(this.order);
}

class AddOrderFailureState extends AddOrderState {
  final String errorMessage;
  AddOrderFailureState(this.errorMessage);
}
