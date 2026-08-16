part of 'discounts_cubit.dart';

abstract class DiscountsState {}

class DiscountsInitial extends DiscountsState {}

class DiscountsLoading extends DiscountsState {}

class DiscountsSuccess extends DiscountsState {
  final List<DiscountModel> discounts;
  DiscountsSuccess(this.discounts);
}

class DiscountsFailure extends DiscountsState {
  final String errorMessage;
  DiscountsFailure(this.errorMessage);
}
