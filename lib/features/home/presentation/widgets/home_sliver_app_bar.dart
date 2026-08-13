// import 'package:al_attrash/core/services/cache_helper.dart';
// import 'package:al_attrash/core/utils/app_text_style.dart';
// import 'package:al_attrash/core/utils/consts.dart';
// import 'package:flutter/material.dart';

// class HomeSliverAppBar extends StatelessWidget {
//   const HomeSliverAppBar({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final colorScheme = Theme.of(context).colorScheme;
//     return SliverAppBar(
//       floating: true,
//       pinned: true,
//       elevation: 0,
//       backgroundColor: colorScheme.surface,
//       centerTitle: true,
//       automaticallyImplyLeading: false,
//       title: Text(
//         'أهلاً وسهلاً يا ${CacheHelper.getData(key: Consts.kNameKye)}', // يمكن استبدال "أحمد" لاحقاً باسم المستخدم الفعلي
//         style: AppTextStyle.textStyleTitleBold(
//           context,
//         ).copyWith(color: colorScheme.primary),
//       ),
//       actions: [
//         IconButton(
//           icon: Icon(
//             Icons.storefront_outlined,
//             size: Consts.kSizedIconTitle,
//             color: colorScheme.primary, // أخذ اللون من الثيم الأساسي
//           ),
//           onPressed: () {},
//         ),
//       ],
//     );
//   }
// }
import 'package:al_attrash/core/services/cache_helper.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:flutter/material.dart';

class HomeSliverAppBar extends StatelessWidget {
  const HomeSliverAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final userName = CacheHelper.getData(key: Consts.kNameKye) ?? '';

    return SliverAppBar(
      floating: true,
      pinned: true,
      elevation: 0,
      backgroundColor: colorScheme.surface,
      centerTitle: true,
      automaticallyImplyLeading: false,

      // 🌟 التحكم بالارتفاع عند التوسع (يمكنك تعديل الرقم حسب الحاجة)
      expandedHeight: 75,

      // 🌟 وضع العنوان داخل FlexibleSpaceBar ليعطي المظهر التفاعلي للطول
      flexibleSpace: FlexibleSpaceBar(
        centerTitle: true,
        // titlePadding: const EdgeInsets.only(bottom: 16), // ضبط المحاذاة الحرة
        title: Text(
          'أهلاً وسهلاً بك يا  $userName',
          style: AppTextStyle.textStyleTitle(
            context,
          ).copyWith(color: colorScheme.primary),
        ),
      ),

      actions: [
        IconButton(
          icon: Icon(
            Icons.storefront_outlined,
            size: Consts.kSizedIconTitle,
            color: colorScheme.primary,
          ),
          onPressed: () {},
        ),
      ],
    );
  }
}
