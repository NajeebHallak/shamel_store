import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:flutter/material.dart';

class BranchesBottomSheet extends StatelessWidget {
  const BranchesBottomSheet();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    // 14 فرعاً لمتجر الأطرش مع مسافات وصور
    final branches = [
      {
        'name': 'فرع الراموسة',
        'distance': '0.8 كم',
        'isCurrent': true,
        'image':
            'https://images.unsplash.com/photo-1578916171728-46686eac8d58?q=80&w=200',
      },
      {
        'name': 'فرع المزة',
        'distance': '2.5 كم',
        'isCurrent': false,
        'image':
            'https://images.unsplash.com/photo-1604719312566-8912e9227c6a?q=80&w=200',
      },
      {
        'name': 'فرع أبو رمانة',
        'distance': '4.2 كم',
        'isCurrent': false,
        'image':
            'https://images.unsplash.com/photo-1534723452862-4c874018d66d?q=80&w=200',
      },
      {
        'name': 'فرع الشعلان',
        'distance': '5.1 كم',
        'isCurrent': false,
        'image':
            'https://images.unsplash.com/photo-1588964895597-cfccd6e2a09c?q=80&w=200',
      },
      {
        'name': 'فرع المالكي',
        'distance': '6.0 كم',
        'isCurrent': false,
        'image':
            'https://images.unsplash.com/photo-1542838132-92c53300491e?q=80&w=200',
      },
      {
        'name': 'فرع باب توما',
        'distance': '7.3 كم',
        'isCurrent': false,
        'image':
            'https://images.unsplash.com/photo-1516997184852-5a33990b50de?q=80&w=200',
      },
      {
        'name': 'فرع مشروع دمر',
        'distance': '8.5 كم',
        'isCurrent': false,
        'image':
            'https://images.unsplash.com/photo-1501504905252-473c47e087f8?q=80&w=200',
      },
      {
        'name': 'فرع كفرسوسة',
        'distance': '9.2 كم',
        'isCurrent': false,
        'image':
            'https://images.unsplash.com/photo-1550989460-0adf9ea622e2?q=80&w=200',
      },
      {
        'name': 'فرع الميدان',
        'distance': '10.1 كم',
        'isCurrent': false,
        'image':
            'https://images.unsplash.com/photo-1601599561096-f87c95fff1e9?q=80&w=200',
      },
      {
        'name': 'فرع التجارة',
        'distance': '11.5 كم',
        'isCurrent': false,
        'image':
            'https://images.unsplash.com/photo-1583258292688-d0213dc5a3a8?q=80&w=200',
      },
      {
        'name': 'فرع القصاع',
        'distance': '12.3 كم',
        'isCurrent': false,
        'image':
            'https://images.unsplash.com/photo-1578916171728-46686eac8d58?q=80&w=200',
      },
      {
        'name': 'فرع المهاجرين',
        'distance': '14.0 كم',
        'isCurrent': false,
        'image':
            'https://images.unsplash.com/photo-1604719312566-8912e9227c6a?q=80&w=200',
      },
      {
        'name': 'فرع برزة',
        'distance': '15.5 كم',
        'isCurrent': false,
        'image':
            'https://images.unsplash.com/photo-1534723452862-4c874018d66d?q=80&w=200',
      },
      {
        'name': 'فرع جرمانا',
        'distance': '18.2 كم',
        'isCurrent': false,
        'image':
            'https://images.unsplash.com/photo-1588964895597-cfccd6e2a09c?q=80&w=200',
      },
    ];

    return FractionallySizedBox(
      heightFactor: 0.7,
      child: Container(
        padding: Consts.kPadding,
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.vertical(top: Consts.kBorderCircularSheet),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min, // ليأخذ مساحة المحتوى فقط
          children: [
            // مقبض السحب (Drag Handle)
            Container(
              width: 40.rW,
              height: 4.rH,
              decoration: BoxDecoration(
                color: colorScheme.onSurfaceVariant.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(2.rW),
              ),
            ),
            AppGap.h16,
            // العنوان
            Text(
              'اختر الفرع الأقرب إليك',
              style: AppTextStyle.textStyleTitleBold(context),
            ),
            AppGap.h24,
            // قائمة الفروع
            Flexible(
              child: ListView.separated(
                shrinkWrap:
                    true, // مهم جداً داخل BottomSheet لعدم أخذ مساحة كاملة
                itemCount: branches.length,
                separatorBuilder: (context, index) => Divider(
                  color: colorScheme.primaryContainer.withValues(alpha: 0.5),
                  height: 20.rH,
                ),
                itemBuilder: (context, index) {
                  final branch = branches[index];
                  final isCurrent = branch['isCurrent'] as bool;

                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Container(
                      width: 50.rW,
                      height: 50.rW,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: isCurrent
                            ? Border.all(
                                color: colorScheme.primary,
                                width: 2.rW,
                              )
                            : Border.all(
                                color: colorScheme.primaryContainer,
                                width: 1.rW,
                              ),
                        image: DecorationImage(
                          image: NetworkImage(branch['image'] as String),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    title: Text(
                      branch['name'] as String,
                      style: AppTextStyle.textStyleTitle(context).copyWith(
                        fontWeight: isCurrent
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                    subtitle: Padding(
                      padding: EdgeInsets.only(top: 4.rH),
                      child: Row(
                        children: [
                          Icon(
                            Icons.location_on,
                            size: 14.rW,
                            color: Colors.grey,
                          ),
                          AppGap.w4,
                          Text(
                            'يبعد ${branch['distance']}',
                            style: AppTextStyle.textStylelabel(
                              context,
                            ).copyWith(color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                    trailing: isCurrent
                        ? Icon(
                            Icons.check_circle,
                            color: colorScheme.primary,
                            size: Consts.kSizedIcon,
                          )
                        : null,
                    onTap: () {
                      // TODO: عملية تغيير الفرع وربطها بالـ State
                      Navigator.pop(context); // إغلاق النافذة
                    },
                  );
                },
              ),
            ),
            AppGap.h30, // فراغ إضافي في الأسفل
          ],
        ),
      ),
    );
  }
}
