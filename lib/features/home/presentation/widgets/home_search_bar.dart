import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/wigets/custom_search_bar.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: Consts.kPadding,
      child: CustomSearchBar(
        hintText: "ابحث عن منتاجتنا......",
        readOnly: true,
        onTap: () {
          GoRouter.of(context).push('/search');
        },
        onFilterTap: () {
          // TODO: Open filter
        },
      ),
    );
  }
}
