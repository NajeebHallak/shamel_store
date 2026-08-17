import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/services/cache_helper.dart';
import 'package:al_attrash/features/home/presentation/widgets/admin_floating_button_widget.dart';
import 'package:al_attrash/features/home/presentation/widgets/discounts_sliver_section.dart.dart';
import 'package:al_attrash/features/home/presentation/widgets/home_image.dart';
import 'package:al_attrash/features/home/presentation/widgets/home_search_bar.dart';
import 'package:al_attrash/features/home/presentation/widgets/home_sliver_app_bar.dart';
import 'package:flutter/material.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit
          .expand, // 👈 هذه الخاصية تجعل الـ Stack يستغل كامل ارتفاع الشاشة
      children: [
        // 1️⃣ المحتوى الرئيسي للصفحة
        CustomScrollView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          slivers: [
            const HomeSliverAppBar(),
            const SliverToBoxAdapter(child: HomeSearchBar()),
            SliverToBoxAdapter(child: AppGap.h50),
            SliverToBoxAdapter(child: HomeImagePage()),
            SliverToBoxAdapter(child: AppGap.h16),
            DiscountsSliverSection(),
            SliverToBoxAdapter(child: AppGap.h50),
          ],
        ),

        // 2️⃣ خيارات الأدمن (Floating Action Button)
        if (CacheHelper.isAdmin)
          Positioned(
            bottom: 16.rH,
            left: 16.rW,
            child: const AdminFloatingButtonWidget(),
          ),
      ],
    );
  }
}
