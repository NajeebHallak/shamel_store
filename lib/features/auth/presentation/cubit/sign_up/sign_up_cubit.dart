import 'package:al_attrash/core/services/cache_helper.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/features/auth/data/model/sign_up_model.dart';
import 'package:al_attrash/features/auth/domain/repository/auth_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:meta/meta.dart';

import '../../../../../core/errors/failure.dart';

part 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit(this.authRepo) : super(SignUpInitial());
  AuthRepo authRepo;
  Future<void> getSignUp(SignUpModel signModel) async {
    emit(SignUpLoading());
    Either<Failure, String> result = await authRepo.SignUp(
      signUpModel: signModel,
    );
    result.fold(
      (Failure) {
        emit(SignUpFailure(Failure.errorMassage));
      },
      (theResult) {
        CacheHelper.saveData(key: Consts.kNameKye, value: signModel.fullName);
        emit(SignUpSuccess(theResult));
      },
    );
  }
}
