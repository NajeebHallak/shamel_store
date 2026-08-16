part of 'managediscounts_cubit.dart';

@immutable
abstract class ManageDiscountsState {}

final class ManageDiscountsInitial extends ManageDiscountsState {}

final class ManageDiscountsLoading extends ManageDiscountsState {}

final class AddDiscountSuccess extends ManageDiscountsState {
  final DiscountModel discount;
  AddDiscountSuccess(this.discount);
}

final class UpdateDiscountSuccess extends ManageDiscountsState {}

final class DeleteDiscountSuccess extends ManageDiscountsState {}

final class ManageDiscountsFailure extends ManageDiscountsState {
  final String errMessage;
  ManageDiscountsFailure(this.errMessage);
}
