import 'package:al_attrash/features/home/data/model/discount_model.dart';
import 'package:al_attrash/features/home/domain/repository/home_repo.dart';
import 'package:bloc/bloc.dart';

part 'discounts_state.dart';

class DiscountsCubit extends Cubit<DiscountsState> {
  final HomeRepo homeRepo;

  DiscountsCubit(this.homeRepo) : super(DiscountsInitial());

  Future<void> getDiscounts() async {
    emit(DiscountsLoading());
    var result = await homeRepo.fetchDiscounts();

    result.fold(
      (failure) {
        if (!isClosed) return emit(DiscountsFailure(failure.errorMassage));
      },
      (discounts) {
        if (!isClosed) return emit(DiscountsSuccess(discounts));
      },
    );
  }
}
