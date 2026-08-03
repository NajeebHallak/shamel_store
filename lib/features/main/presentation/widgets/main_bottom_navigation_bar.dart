import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/features/main/presentation/widgets/bloc_builder_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';

class MainBottomNavigationBar extends StatelessWidget {
  const MainBottomNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      // margin: Consts.kPadding,
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: Consts.kBorderRadius,

        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1), // درجة عتمة الظل
            blurRadius: 20, // درجة تنعيم/ضببية الظل
            spreadRadius: 2, // 👈 يوزع الظل حول الحواف كاملة
            offset: Offset.zero, // 👈 تجعل الظل محيطاً بكل الاتجاهات (360 درجة)
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: Consts.kBorderRadius,
        child: Theme(
          data: Theme.of(context).copyWith(
            splashColor: Colors.transparent, // إلغاء التوهج الفضي
            highlightColor: colorScheme.primary.withValues(alpha: 0.15),
          ),
          child: BlocBuilderBottomNavigationBar(),
        ),
      ),
    );
  }
}
