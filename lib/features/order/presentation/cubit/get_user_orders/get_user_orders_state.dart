part of 'get_user_orders_cubit.dart';

@immutable
abstract class GetUserOrdersState {}

class GetUserOrdersInitialState extends GetUserOrdersState {}

class GetUserOrdersLoadingState extends GetUserOrdersState {}

class GetUserOrdersSuccessState extends GetUserOrdersState {
  final List<OrderModel> orders;
  GetUserOrdersSuccessState(this.orders);
}

class GetUserOrdersFailureState extends GetUserOrdersState {
  final String errorMessage;
  GetUserOrdersFailureState(this.errorMessage);
}
