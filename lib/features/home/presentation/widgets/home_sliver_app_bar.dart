import 'package:flutter/material.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';

class HomeSliverAppBar extends StatelessWidget {
  const HomeSliverAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return SliverAppBar(
      floating: true,
      pinned: true,
      elevation: 0,
      backgroundColor: colorScheme.surface,
      centerTitle: true,
      automaticallyImplyLeading: false,
      title: Text(
        'أهلاً وسهلاً يا أحمد', // يمكن استبدال "أحمد" لاحقاً باسم المستخدم الفعلي
        style: AppTextStyle.textStyleTitleBold(
          context,
        ).copyWith(color: colorScheme.primary),
      ),
      actions: [
        IconButton(
          icon: Icon(
            Icons.storefront_outlined,
            size: Consts.kSizedIconTitle,
            color: colorScheme.primary, // أخذ اللون من الثيم الأساسي
          ),
          onPressed: () {},
        ),
      ],
    );
  }
}
