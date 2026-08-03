import 'package:al_attrash/features/home/presentation/screens/home_page.dart';
import 'package:al_attrash/features/main/presentation/cubit/main_layout_cubit.dart';
import 'package:al_attrash/features/setting/presentation/screens/settings_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MainBody extends StatelessWidget {
  const MainBody({super.key});

  @override
  Widget build(BuildContext context) {
    PageController pageController = BlocProvider.of<MainLayoutCubit>(
      context,
    ).pageController;
    // 🌟 قائمة الصفحات الخمس
    final List<Widget> pages = const [
      Center(child: HomePage()), // 1. الرئيسية
      Center(child: Text('صفحة المتاجر')), // 2. المتاجر
      Center(child: Text('صفحة السلة')), // 3. السلة
      Center(child: Text('صفحة المفضلة')), // 4. المفضلة
      SettingsPage(), // 5. الإعدادات
    ];

    return PageView(
      controller: pageController,
      onPageChanged: (index) {
        bool isTapNavigating = BlocProvider.of<MainLayoutCubit>(
          context,
        ).isTapNavigating;
        if (!isTapNavigating) {
          BlocProvider.of<MainLayoutCubit>(context).emitChangePage(index);
        }
      },

      children: pages,
    );
  }
}
