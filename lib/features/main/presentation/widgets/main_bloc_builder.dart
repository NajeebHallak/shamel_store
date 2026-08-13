import 'package:al_attrash/features/favorites/presentation/screens/favorites_page.dart';
import 'package:al_attrash/features/home/presentation/screens/home_page.dart';
import 'package:al_attrash/features/main/presentation/cubit/main_layout_cubit.dart';
import 'package:al_attrash/features/main/presentation/widgets/main_bottom_navigation_bar.dart';
import 'package:al_attrash/features/order/presentation/screens/cart_page.dart';
import 'package:al_attrash/features/setting/presentation/screens/settings_page.dart';
import 'package:al_attrash/features/store/presentation/screens/store_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MainBlocBuilder extends StatelessWidget {
  const MainBlocBuilder({super.key});

  final List<Widget> _mainBody = const [
    Center(child: HomePage()), // 1. الرئيسية
    StorePage(), // 2. المتاجر
    CartPage(), // 3. السلة
    FavoritesPage(), // 4. المفضلة
    SettingsPage(), // 5. الإعدادات
  ];

  @override
  Widget build(BuildContext context) {
    // buildWhen تمنع إعادة بناء الـ MainPage بالكامل إلا إذا تغير الـ Index بالفعل
    return BlocBuilder<MainLayoutCubit, MainLayoutState>(
      buildWhen: (previous, current) => previous != current,
      builder: (context, state) {
        int currentIndxe = BlocProvider.of<MainLayoutCubit>(
          context,
        ).currentIndex;
        return SafeArea(
          child: Scaffold(
            body: _mainBody[currentIndxe],
            bottomNavigationBar: MainBottomNavigationBar(),
          ),
        );
      },
    );
  }
}
