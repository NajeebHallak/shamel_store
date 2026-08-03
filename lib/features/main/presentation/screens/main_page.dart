import 'package:al_attrash/features/main/presentation/cubit/main_layout_cubit.dart';
import 'package:al_attrash/features/main/presentation/widgets/main_body.dart';
import 'package:al_attrash/features/main/presentation/widgets/main_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MainLayoutCubit(),
      child: SafeArea(
        child: Scaffold(
          body: MainBody(),

          // 🌟 3. ربط الـ CustomBottomNavigationBar
          bottomNavigationBar: MainBottomNavigationBar(),
        ),
      ),
    );
  }
}
