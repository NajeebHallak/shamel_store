import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/features/home/presentation/widgets/home_search_bar.dart';
import 'package:al_attrash/features/home/presentation/widgets/home_sliver_app_bar.dart';
import 'package:al_attrash/features/home/presentation/widgets/home_special_offers_section.dart';
import 'package:al_attrash/features/home/presentation/widgets/home_supermarket_section.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // 1. الترويسة (الترحيب)
          const HomeSliverAppBar(),
          // 3. شريط البحث
          const SliverToBoxAdapter(child: HomeSearchBar()),
          SliverToBoxAdapter(child: AppGap.h16),

          // 6. العروض المميزة
          const SliverToBoxAdapter(child: HomeSpecialOffersSection()),

          // 7. أقسام السوبر ماركت (طريق مختصر للمتجر)
          const SliverToBoxAdapter(child: HomeSupermarketSection()),
          SliverToBoxAdapter(child: AppGap.h50),

          SliverToBoxAdapter(child: AppGap.h50),
        ],
      ),
    );
  }
}
