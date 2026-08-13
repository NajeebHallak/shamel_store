import 'dart:ui';

import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProductDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const ProductDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: Padding(
        padding: EdgeInsets.all(8.rW),
        child: ClipOval(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              color: colorScheme.surface.withValues(
                alpha: 0.6,
              ), // خلفية زجاجية أنيقة
              child: IconButton(
                icon: Padding(
                  padding: EdgeInsets.only(left: 6.rW), // توسيط أيقونة الرجوع
                  child: Icon(
                    Icons.arrow_back,
                    color: colorScheme.onSurface,
                    size: 18,
                  ),
                ),
                onPressed: () => context.pop(),
              ),
            ),
          ),
        ),
      ),
      actions: [
        // Padding(
        //   padding: EdgeInsets.all(8.rW),
        //   child: ClipOval(
        //     child: BackdropFilter(
        //       filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        //       child: Container(
        //         color: colorScheme.surface.withValues(
        //           alpha: 0.6,
        //         ), // خلفية زجاجية أنيقة
        //         child: IconButton(
        //           icon: Icon(
        //             Icons.share_outlined,
        //             color: colorScheme.onSurface,
        //             size: 20,
        //           ),
        //           onPressed: () {},
        //         ),
        //       ),
        //     ),
        //   ),
        // ),
        AppGap.w8,
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
