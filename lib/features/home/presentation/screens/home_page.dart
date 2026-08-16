import 'package:al_attrash/core/utils/server_locator_get_it.dart';
import 'package:al_attrash/features/home/data/repository/home_repo_impl.dart';
import 'package:al_attrash/features/home/presentation/cubit/discounts/discounts_cubit.dart';
import 'package:al_attrash/features/home/presentation/widgets/bloc_builder_home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          DiscountsCubit(getIt<HomeRepoImpl>())..getDiscounts(),
      child: const BlocBuilderHomePage(),
    );
  }
}
