import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';

part 'change_password_state.dart';

class ChangePasswordCubit extends Cubit<ChangePasswordState> {
  ChangePasswordCubit() : super(ChangePasswordInitial());

  void emitChangePassword() {
    emit(ChangePasswordSuccess());
  }

  ///////////////وقت يجو البيانات نكمل
}
