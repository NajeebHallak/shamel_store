import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/services/cache_helper.dart';
import 'package:al_attrash/features/store/presentation/widgets/category_bloc_consumer.dart';
import 'package:al_attrash/features/store/presentation/widgets/product_bloc_consumer.dart';
import 'package:al_attrash/features/store/presentation/widgets/store_admin_floating-button-widget.dart';
import 'package:al_attrash/features/store/presentation/widgets/store_search_section.dart';
import 'package:flutter/material.dart';

class StorePage extends StatelessWidget {
  const StorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit
          .expand, // 👈 هذه الخاصية تجعل الـ Stack يستغل كامل ارتفاع الشاشة
      children: [
        // 1️⃣ المحتوى الرئيسي
        SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppGap.h10,
              AppGap.h20,
              const StoreSearchSection(),
              AppGap.h32,
              CategoryBlocConsumer(),
              AppGap.h50,
              ProductBlocConsumer(),
              AppGap.h50,
            ],
          ),
        ),

        // 2️⃣ زر إدارة المتجر العائم الخاص بالـ Store فقط
        if (CacheHelper.isAdmin)
          Positioned(
            bottom: 16.rH,
            left: 16.rW,
            child: const StoreAdminFloatingButtonWidget(),
          ),
      ],
    );
  }
}
