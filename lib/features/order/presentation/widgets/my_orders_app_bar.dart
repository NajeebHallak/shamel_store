import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:flutter/material.dart';

class MyOrdersAppBar extends AppBar {
  final BuildContext context;
  MyOrdersAppBar({super.key, required this.context})
    : super(
        title: Text('طلباتي', style: AppTextStyle.textStyleTitleBold(context)),
        centerTitle: true,
      );
}
