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
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    // جلب اسم المستخدم بآمان
    final String rawName = CacheHelper.getData(key: Consts.kNameKye) ?? '';
    final String userName = rawName.trim().isNotEmpty
        ? rawName.trim().split(' ').first
        : 'زائرنا العزيز';

    return SliverAppBar(
      floating: true,
      pinned: true,
      elevation: 0,
      scrolledUnderElevation: 2.0,
      backgroundColor: colorScheme.surface,
      surfaceTintColor: colorScheme.primary,
      centerTitle: false,
      automaticallyImplyLeading: false,
      expandedHeight: 110.0,

      flexibleSpace: FlexibleSpaceBar(
        collapseMode: CollapseMode.pin,
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                colorScheme.primary.withValues(alpha: 0.08),
                colorScheme.surface,
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20.0,
                vertical: 8.0,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // 1️⃣ أفتار الملف الشخصي الداكن والناعم
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: colorScheme.primary.withValues(alpha: 0.12),
                          blurRadius: 10.0,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: CircleAvatar(
                      radius: 24.0,
                      backgroundColor: colorScheme.primary,
                      child: Text(
                        userName != 'زائرنا العزيز' && userName.isNotEmpty
                            ? userName[0].toUpperCase()
                            : '☕',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 18.0,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14.0),

                  // 2️⃣ نصوص الترحيب البسيطة
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'زائرنا العزيز '
                          'أهلاً بك  ',
                          style:
                              (AppTextStyle.textStyleSubTitle(context) ??
                                      const TextStyle())
                                  .copyWith(
                                    color: colorScheme.onSurface.withValues(
                                      alpha: 0.6,
                                    ),
                                    fontSize: 13.0,
                                  ),
                        ),
                        const SizedBox(height: 2.0),
                        Text(
                          userName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: (AppTextStyle.textStyleTitleBold(context))
                              .copyWith(
                                color: colorScheme.onSurface,
                                fontSize: 18.0,
                              ),
                        ),
                      ],
                    ),
                  ),

                  // 3️⃣ أيقونة متجر جمالية أنيقة وثابتة
                  Container(
                    padding: const EdgeInsets.all(10.0),
                    decoration: BoxDecoration(
                      color: colorScheme.primary.withValues(alpha: 0.08),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.storefront_rounded,
                      color: colorScheme.primary,
                      size: 22.0,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
