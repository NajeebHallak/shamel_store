part of 'update_order_cubit.dart';

@immutable
abstract class UpdateOrderState {}

class UpdateOrderInitial extends UpdateOrderState {}

class UpdateOrderLoadingState extends UpdateOrderState {}

class UpdateOrderSuccessState extends UpdateOrderState {}

class UpdateOrderFailureState extends UpdateOrderState {
  final String errorMessage;
  UpdateOrderFailureState(this.errorMessage);
}
