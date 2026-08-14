part of 'deleteorder_cubit.dart';

@immutable
abstract class DeleteOrderState {}

class DeleteOrderInitial extends DeleteOrderState {}

class DeleteOrderLoading extends DeleteOrderState {}

class DeleteOrderSuccess extends DeleteOrderState {}

class DeleteOrderFailure extends DeleteOrderState {
  final String errorMessage;
  DeleteOrderFailure({required this.errorMessage});
}
