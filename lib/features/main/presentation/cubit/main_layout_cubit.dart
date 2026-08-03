import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';

part 'main_layout_state.dart';

class MainLayoutCubit extends Cubit<MainLayoutState> {
  MainLayoutCubit() : super(MainLayoutInitial());
  int currentIndex = 0;

  final PageController pageController = PageController();
  bool isTapNavigating = false;
  void emitChangePage(int index) {
    if (currentIndex != index) {
      currentIndex = index;
      emit(MainLayoutChange(currentIndex: index));
    }
  }

  void onChangePage(int index) async {
    isTapNavigating = true;
    await pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOutCirc,
    );
    isTapNavigating = false;
  }
}
