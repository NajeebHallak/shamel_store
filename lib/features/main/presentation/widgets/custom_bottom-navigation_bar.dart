import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/features/main/presentation/cubit/main_layout_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';

class CustomBottomNavigationBar extends StatelessWidget {
  const CustomBottomNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    AppLocalizations l10n = AppLocalizations.of(context)!;
    int selectedIndex = BlocProvider.of<MainLayoutCubit>(context).currentIndex;
    return BottomNavigationBar(
      currentIndex: selectedIndex, // ربطه بالمتغير الديناميكي
      onTap: (index) async {
        BlocProvider.of<MainLayoutCubit>(context).emitChangePage(index);
        BlocProvider.of<MainLayoutCubit>(context).onChangePage(index);
      }, // ربطه بدالة الضغط
      type: BottomNavigationBarType.fixed,
      backgroundColor: Theme.of(context).colorScheme.surface,

      // 🎨 الألوان المأخوذة من الثيم
      selectedItemColor: Theme.of(context).colorScheme.primary,
      unselectedItemColor: Theme.of(
        context,
      ).colorScheme.onSurfaceVariant.withValues(alpha: 0.6),

      // 🔍 التحكم في أحجام النصوص (تنعيم التكبير)
      showSelectedLabels: true,
      showUnselectedLabels: true,
      selectedFontSize: 13.rSp, // 👈 تكبير حجم نص الزر المحدد
      unselectedFontSize: 10.rSp, // 👈 حجم نص باقي الأزرار
      // 🔍 التحكم في حجم الأيقونات مباشرة
      selectedIconTheme: IconThemeData(
        size: Consts.kSizedIconTitle, // 👈 تكبير أيقونة الزر المحدد (بارزة)
      ),
      unselectedIconTheme: IconThemeData(
        size: Consts.kSizedIcon, // 👈 حجم الأيقونات العادية
      ),

      items: [
        // 1. الرئيسية
        BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          activeIcon: Icon(Icons.home_rounded),
          label: l10n.home,
        ),

        // 2. المتاجر
        BottomNavigationBarItem(
          icon: Icon(Icons.storefront_outlined),
          activeIcon: Icon(Icons.storefront_rounded),
          label: l10n.stores,
        ),

        // 3. السلة
        BottomNavigationBarItem(
          icon: Icon(Icons.shopping_cart_outlined),
          activeIcon: Icon(Icons.shopping_cart),
          label: l10n.orders,
        ),

        // 4. المفضلة
        BottomNavigationBarItem(
          icon: Icon(Icons.favorite_outline_rounded),
          activeIcon: Icon(Icons.favorite_rounded),
          label: l10n.favorites,
        ),

        // 5. الإعدادات
        BottomNavigationBarItem(
          icon: Icon(Icons.settings_outlined),
          activeIcon: Icon(Icons.settings_rounded),
          label: l10n.settings,
        ),
      ],
    );
  }
}
