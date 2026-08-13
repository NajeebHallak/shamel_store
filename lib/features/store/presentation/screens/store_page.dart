import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/server_locator_get_it.dart';
import 'package:al_attrash/features/store/data/repository/store_repo_impl.dart/store_repo_impl.dart';
import 'package:al_attrash/features/store/presentation/cubit/category_cuibit/featured_category_cubit.dart';
import 'package:al_attrash/features/store/presentation/cubit/feathred_product/feathred_product_cubit.dart';
import 'package:al_attrash/features/store/presentation/widgets/category_bloc_consumer.dart';
import 'package:al_attrash/features/store/presentation/widgets/product_bloc_consumer.dart';
import 'package:al_attrash/features/store/presentation/widgets/store_search_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StorePage extends StatelessWidget {
  const StorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              FeaturedCategoryCuibit(getIt.get<StoreRepoImpl>())..getCategory(),
        ),

        BlocProvider(
          create: (context) => FeathredProductCubit(getIt.get<StoreRepoImpl>()),
          child: Container(),
        ),
      ],

      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppGap.h10,

              AppGap.h20,
              // قسم البحث والفلترة
              const StoreSearchSection(),
              AppGap.h32,

              // قسم الأقسام الأفقية
              CategoryBlocConsumer(),
              AppGap.h50,
              // قسم المنتجات
              ProductBlocConsumer(),

              AppGap.h50,
            ],
          ),
        ),
      ),
    );
  }
}
