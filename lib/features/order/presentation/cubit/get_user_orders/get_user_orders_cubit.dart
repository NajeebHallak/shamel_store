import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/features/order/data/model/order/order_model.dart';
import 'package:al_attrash/features/order/domain/repository/orders_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:meta/meta.dart';

part 'get_user_orders_state.dart';

class GetUserOrdersCubit extends Cubit<GetUserOrdersState> {
  final OrdersRepo ordersRepo;

  GetUserOrdersCubit(this.ordersRepo) : super(GetUserOrdersInitialState());

  Future<void> getUserOrders(int userId) async {
    emit(GetUserOrdersLoadingState());
    Either<Failure, List<OrderModel>> result = await ordersRepo
        .getOrdersByUserId(userId);
    result.fold(
      (failure) => emit(GetUserOrdersFailureState(failure.errorMassage)),
      (orders) => emit(GetUserOrdersSuccessState(orders)),
    );
  }
}
