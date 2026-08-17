import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/features/auth/data/model/login_model.dart';
import 'package:al_attrash/features/auth/domain/repository/auth_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:meta/meta.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this.authRepo) : super(LoginInitial());

  AuthRepo authRepo;
  Future<void> getLogin(String name, String password, String fulName) async {
    emit(LoginLoading());
    Either<Failure, LoginModel> result = await authRepo.Login(
      name: name,
      password: password,
      fulName: fulName,
    );
    result.fold(
      (Failure) {
        emit(LoginFailure(Failure.errorMassage));
      },
      (LoginModel) {
        emit(LoginSuccess("تم تسجيل الدخول بنجاح"));
      },
    );
  }
}
