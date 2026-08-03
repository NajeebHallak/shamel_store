import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/features/home/presentation/widgets/home_branch_header.dart';
import 'package:al_attrash/features/home/presentation/widgets/home_coffee_section.dart';
import 'package:al_attrash/features/home/presentation/widgets/home_hero_banners.dart';
import 'package:al_attrash/features/home/presentation/widgets/home_instagram_banner.dart';
import 'package:al_attrash/features/home/presentation/widgets/home_search_bar.dart';
import 'package:al_attrash/features/home/presentation/widgets/home_sliver_app_bar.dart';
import 'package:al_attrash/features/home/presentation/widgets/home_supermarket_section.dart';
import 'package:al_attrash/features/home/presentation/widgets/category_products_section.dart';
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

          // 2. معلومات الفرع وتغييره
          const SliverToBoxAdapter(child: HomeBranchHeader()),
          SliverToBoxAdapter(child: AppGap.h16),

          // 3. شريط البحث
          const SliverToBoxAdapter(child: HomeSearchBar()),
          SliverToBoxAdapter(child: AppGap.h16),

          // 4. صور الفرع (البانرات) مع مؤشر السلايدر
          const SliverToBoxAdapter(child: HomeHeroBanners()),
          SliverToBoxAdapter(child: AppGap.h20),

          // 5. ركن القهوة المختصة
          const SliverToBoxAdapter(child: HomeCoffeeSection()),
          SliverToBoxAdapter(child: AppGap.h20),

          // 6. أقسام السوبر ماركت والمنتجات
          const SliverToBoxAdapter(child: HomeSupermarketSection()),
          const SliverToBoxAdapter(child: CategoryProductsSection()),
          SliverToBoxAdapter(child: AppGap.h50),

          // 7. بانر إنستغرام التفاعلي
          const SliverToBoxAdapter(child: HomeInstagramBanner()),

          SliverToBoxAdapter(child: AppGap.h50),
        ],
      ),
    );
  }
}
