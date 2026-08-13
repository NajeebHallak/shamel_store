import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/features/order/data/model/request/update_order_request.dart';
import 'package:al_attrash/features/order/domain/repository/orders_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:meta/meta.dart';

part 'update_order_state.dart';

class UpdateOrderCubit extends Cubit<UpdateOrderState> {
  final OrdersRepo ordersRepo;

  UpdateOrderCubit(this.ordersRepo) : super(UpdateOrderInitial());

  Future<void> updateOrder(int orderId, UpdateOrderRequest request) async {
    emit(UpdateOrderLoadingState());
    Either<Failure, Unit> result = await ordersRepo.updateOrder(
      orderId,
      request,
    );
    result.fold(
      (failure) => emit(UpdateOrderFailureState(failure.errorMassage)),
      (_) => emit(UpdateOrderSuccessState()),
    );
  }
}
