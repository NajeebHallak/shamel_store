import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/router/app_page_name.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AdminActionOptionsSheet extends StatelessWidget {
  const AdminActionOptionsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.0.rW, vertical: 16.0.rH),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.r20),
        ),
        border: Border.all(
          color: colorScheme.primary.withValues(alpha: 0.15),
          width: 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 1️⃣ مقبض السحب الأنيق
          Container(
            width: 40.0.rW,
            height: 4.0.rH,
            margin: EdgeInsets.only(bottom: 16.0.rH),
            decoration: BoxDecoration(
              color: colorScheme.outlineVariant,
              borderRadius: AppRadius.kRadiusSmall8,
            ),
          ),

          // 2️⃣ الترويسة الرئيسية بحجم ولون مميز
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(8.0.rW),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.auto_awesome_rounded,
                  color: colorScheme.primary,
                  size: 20.0.rSp,
                ),
              ),
              10.0.wGap,
              Text(
                'ادارة الصفحة',
                style: TextStyle(
                  fontSize: 17.0.rSp,
                  fontWeight: FontWeight.bold,
                  color: colorScheme.onSurface,
                ),
              ),
            ],
          ),
          20.0.hGap,

          // 3️⃣ كروت الخيارات المميزة
          AdminOptionCard(
            icon: Icons.confirmation_number_rounded,
            title: 'إنشاء كوبون خصم',
            subtitle: 'إضافة كود خصم حصري للعملاء',
            accentColor: colorScheme.tertiary,
            onTap: () {
              context.pop();
              GoRouter.of(context).push(AppPageName.SaveDiscountPage);
              // 🚀 التوجيه لشاشة إنشاء الخصم
            },
          ),
          12.0.hGap,

          AdminOptionCard(
            icon: Icons.add_box_rounded,
            title: 'إضافة قسم جديد',
            subtitle: 'إدراج تصنيف رئيسي إلى قائمة الأقسام',
            accentColor: colorScheme.primary,
            onTap: () {
              context.pop();
              // 🚀 التوجيه لشاشة إضافة منتج
            },
          ),
          16.0.hGap,
        ],
      ),
    );
  }
}

// =============================================================================
// 🎨 WIDGET الكارت المخصص للخيارات (Modern Action Card)
// =============================================================================

class AdminOptionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color accentColor;
  final VoidCallback onTap;

  const AdminOptionCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.accentColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.kRadiusLarge16,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16.0.rW, vertical: 12.0.rH),
          decoration: BoxDecoration(
            color: colorScheme.onSurface.withValues(alpha: 0.04),
            borderRadius: AppRadius.kRadiusLarge16,
            border: Border.all(
              color: colorScheme.primary.withValues(alpha: 0.08),
              width: 1.0,
            ),
          ),
          child: Row(
            children: [
              // حاوية الأيقونة الملونة بدرجة ناعمة
              Container(
                padding: EdgeInsets.all(10.0.rW),
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.12),
                  borderRadius: AppRadius.kRadiusMedium12,
                ),
                child: Icon(icon, color: accentColor, size: 22.0.rSp),
              ),
              12.0.wGap,

              // العنوان والوصف الفرعي
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 14.5.rSp,
                        fontWeight: FontWeight.bold,
                        color: colorScheme.onSurface,
                      ),
                    ),
                    2.0.hGap,
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 11.5.rSp,
                        color: colorScheme.onSurface.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              ),

              // سهم التوجيه اللطيف
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 14.0.rSp,
                color: colorScheme.onSurface.withValues(alpha: 0.3),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
