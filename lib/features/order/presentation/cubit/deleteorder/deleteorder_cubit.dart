import 'package:al_attrash/features/order/domain/repository/orders_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'deleteorder_state.dart';

class DeleteOrderCubit extends Cubit<DeleteOrderState> {
  final OrdersRepo orderRepo;

  DeleteOrderCubit(this.orderRepo) : super(DeleteOrderInitial());

  Future<void> deleteOrder({required int orderId}) async {
    emit(DeleteOrderLoading());

    final result = await orderRepo.deleteOrder(orderId: orderId);
    // 👈 التأكد من أن الكيوبت لا يزال يعمل ولم يتم إغلاقه
    if (isClosed) return;
    result.fold(
      (failure) => emit(DeleteOrderFailure(errorMessage: failure.errorMassage)),
      (_) => emit(DeleteOrderSuccess()),
    );
  }
}
