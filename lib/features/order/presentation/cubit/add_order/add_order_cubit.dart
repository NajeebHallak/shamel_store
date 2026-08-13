import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/features/order/data/model/order/order_model.dart';
import 'package:al_attrash/features/order/data/model/request/create_order_request.dart';
import 'package:al_attrash/features/order/domain/repository/orders_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:meta/meta.dart';

part 'add_order_state.dart';

class AddOrderCubit extends Cubit<AddOrderState> {
  final OrdersRepo ordersRepo;

  AddOrderCubit(this.ordersRepo) : super(AddOrderInitial());

  Future<void> addOrder(CreateOrderRequest request) async {
    emit(AddOrderLoadingState());
    Either<Failure, OrderModel> result = await ordersRepo.addOrder(request);
    result.fold(
      (failure) => emit(AddOrderFailureState(failure.errorMassage)),
      (order) => emit(AddOrderSuccessState(order)),
    );
  }
}
