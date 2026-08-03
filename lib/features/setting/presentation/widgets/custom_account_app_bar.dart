import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// ignore: must_be_immutable
class CustomAccountAppBar extends AppBar {
  BuildContext context;
  final String text;
  CustomAccountAppBar({super.key, required this.context, required this.text})
    : super(
        automaticallyImplyLeading: false,
        leading: IconButton(
          onPressed: () {
            GoRouter.of(context).pop();
          },
          icon: Icon(
            Icons.keyboard_double_arrow_left,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        centerTitle: true,
        title: Text(text, style: AppTextStyle.textStyleTitleBold(context)),
      );
}
