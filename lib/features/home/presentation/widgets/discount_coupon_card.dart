// import 'package:al_attrash/features/home/data/model/discount_model.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

// // =============================================================================
// // 1️⃣ MAIN CARD WIDGET WITH BACKGROUND IMAGE
// // =============================================================================

// class DiscountCouponCard extends StatelessWidget {
//   final DiscountModel discount;

//   const DiscountCouponCard({super.key, required this.discount});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 300.0,
//       height: 160.0,
//       margin: const EdgeInsets.only(left: 12.0),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(18.0),
//         child: Stack(
//           children: [
//             // 1️⃣ صورة الخلفية (يمكن استبدال الرابط بـ discount.imageUrl أو صورة محلية)
//             const CouponBackgroundImage(),

//             // 2️⃣ طبقة التغشية (Gradient Overlay) لضمان وضوح النصوص في كل الأوضاع
//             const CouponGradientOverlay(),

//             // 3️⃣ المحتوى (نسبة الخصم، الكود، تاريخ الانتهاء)
//             Padding(
//               padding: const EdgeInsets.all(14.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   CouponHeaderRow(discount: discount),
//                   CouponCodeRow(code: discount.code),
//                   CouponFooterRow(validTo: discount.validTo),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // =============================================================================
// // 2️⃣ BACKGROUND & OVERLAY WIDGETS
// // =============================================================================

// class CouponBackgroundImage extends StatelessWidget {
//   const CouponBackgroundImage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Positioned.fill(
//       child: Image.asset(
//         // صورة خلفية جمالية تعبر عن المتجر (يمكن تغييرها لصورة ديناميكية من Model)
//         'assets/images/sale.jpg',
//         fit: BoxFit.cover,
//         errorBuilder: (context, error, stackTrace) =>
//             Container(color: Theme.of(context).colorScheme.primaryContainer),
//       ),
//     );
//   }
// }

// class CouponGradientOverlay extends StatelessWidget {
//   const CouponGradientOverlay({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;

//     return Positioned.fill(
//       child: Container(
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topRight,
//             end: Alignment.bottomLeft,
//             colors: isDark
//                 ? [
//                     Colors.black.withValues(alpha: 0.75),
//                     Colors.black.withValues(alpha: 0.85),
//                   ]
//                 : [
//                     Colors.black.withValues(alpha: 0.55),
//                     Colors.black.withValues(alpha: 0.75),
//                   ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// // =============================================================================
// // 3️⃣ CONTENT ROWS
// // =============================================================================

// class CouponHeaderRow extends StatelessWidget {
//   final DiscountModel discount;

//   const CouponHeaderRow({super.key, required this.discount});

//   @override
//   Widget build(BuildContext context) {
//     final String formattedValue = discount.discountType == 0
//         ? '%${discount.discountValue.toInt()} خصم'
//         : '${discount.discountValue.toInt()} \$ خصم';

//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         // شارة عرض خاص
//         Container(
//           padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
//           decoration: BoxDecoration(
//             color: Colors.amber.shade700,
//             borderRadius: BorderRadius.circular(20.0),
//           ),
//           child: const Row(
//             children: [
//               Icon(
//                 Icons.local_fire_department_rounded,
//                 size: 13.0,
//                 color: Colors.white,
//               ),
//               SizedBox(width: 4.0),
//               Text(
//                 'عرض خاص',
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 10.5,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ],
//           ),
//         ),

//         // قيمة الخصم الكبير
//         Text(
//           formattedValue,
//           style: const TextStyle(
//             fontSize: 20.0,
//             fontWeight: FontWeight.w900,
//             color: Colors.white,
//             shadows: [
//               Shadow(
//                 blurRadius: 8.0,
//                 color: Colors.black45,
//                 offset: Offset(0, 2),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }

// class CouponCodeRow extends StatelessWidget {
//   final String code;

//   const CouponCodeRow({super.key, required this.code});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 6.0),
//       decoration: BoxDecoration(
//         color: Colors.white.withValues(alpha: 0.15),
//         borderRadius: BorderRadius.circular(12.0),
//         border: Border.all(
//           color: Colors.white.withValues(alpha: 0.25),
//           width: 1.0,
//         ),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 'كود الخصم',
//                 style: TextStyle(
//                   fontSize: 9.5,
//                   color: Colors.white.withValues(alpha: 0.8),
//                 ),
//               ),
//               Text(
//                 code,
//                 style: const TextStyle(
//                   fontSize: 15.0,
//                   fontWeight: FontWeight.bold,
//                   letterSpacing: 1.5,
//                   color: Colors.white,
//                 ),
//               ),
//             ],
//           ),
//           ElevatedButton.icon(
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Theme.of(context).colorScheme.primary,
//               foregroundColor: Colors.white,
//               elevation: 0,
//               padding: const EdgeInsets.symmetric(
//                 horizontal: 10.0,
//                 vertical: 4.0,
//               ),
//               minimumSize: Size.zero,
//               tapTargetSize: MaterialTapTargetSize.shrinkWrap,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(8.0),
//               ),
//             ),
//             onPressed: () => handleCopy(context),
//             icon: const Icon(Icons.copy_rounded, size: 12.0),
//             label: const Text(
//               'نسخ الكود',
//               style: TextStyle(fontSize: 11.0, fontWeight: FontWeight.bold),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   void handleCopy(BuildContext context) {
//     Clipboard.setData(ClipboardData(text: code));
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text('تم نسخ الكود ($code) بنجاح! 🎉'),
//         duration: const Duration(seconds: 2),
//         behavior: SnackBarBehavior.floating,
//       ),
//     );
//   }
// }

// class CouponFooterRow extends StatelessWidget {
//   final DateTime? validTo;

//   const CouponFooterRow({super.key, required this.validTo});

//   @override
//   Widget build(BuildContext context) {
//     final String expiryDate = validTo != null
//         ? "${validTo!.year}/${validTo!.month.toString().padLeft(2, '0')}/${validTo!.day.toString().padLeft(2, '0')}"
//         : '--/--/----';

//     return Row(
//       mainAxisAlignment: MainAxisAlignment.end,
//       children: [
//         Icon(
//           Icons.access_time_rounded,
//           size: 12.0,
//           color: Colors.white.withValues(alpha: 0.85),
//         ),
//         const SizedBox(width: 4.0),
//         Text(
//           'متاح حتى: $expiryDate',
//           style: TextStyle(
//             fontSize: 10.5,
//             fontWeight: FontWeight.w500,
//             color: Colors.white.withValues(alpha: 0.85),
//           ),
//         ),
//       ],
//     );
//   }
// }
import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/services/cache_helper.dart';
import 'package:al_attrash/core/utils/toast_helper.dart';
import 'package:al_attrash/features/home/data/model/discount_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// =============================================================================
// 1️⃣ MAIN CARD WIDGET WITH BACKGROUND IMAGE & ADMIN ACTIONS
// =============================================================================

class DiscountCouponCard extends StatelessWidget {
  final DiscountModel discount;

  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const DiscountCouponCard({
    super.key,
    required this.discount,

    this.onEdit,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300.0,
      height: 160.0,
      margin: const EdgeInsets.only(left: 12.0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18.0),
        child: Stack(
          children: [
            // 1️⃣ صورة الخلفية
            const CouponBackgroundImage(),

            // 2️⃣ طبقة التغشية (Gradient Overlay)
            const CouponGradientOverlay(),

            // 3️⃣ المحتوى الرئيسية
            Padding(
              padding: const EdgeInsets.all(14.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CouponHeaderRow(
                    discount: discount,

                    onEdit: onEdit,
                    onDelete: onDelete,
                  ),
                  CouponCodeRow(code: discount.code),
                  CouponFooterRow(validTo: discount.validTo),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// 2️⃣ BACKGROUND & OVERLAY WIDGETS
// =============================================================================

class CouponBackgroundImage extends StatelessWidget {
  const CouponBackgroundImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Image.asset(
        'assets/images/sale.jpg',
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) =>
            Container(color: Theme.of(context).colorScheme.primaryContainer),
      ),
    );
  }
}

class CouponGradientOverlay extends StatelessWidget {
  const CouponGradientOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Positioned.fill(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: isDark
                ? [
                    Colors.black.withValues(alpha: 0.75),
                    Colors.black.withValues(alpha: 0.85),
                  ]
                : [
                    Colors.black.withValues(alpha: 0.55),
                    Colors.black.withValues(alpha: 0.75),
                  ],
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// 3️⃣ CONTENT ROWS WITH ADMIN OPTIONS
// =============================================================================

class CouponHeaderRow extends StatelessWidget {
  final DiscountModel discount;

  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const CouponHeaderRow({
    super.key,
    required this.discount,

    this.onEdit,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final String formattedValue = discount.discountType == 0
        ? '%${discount.discountValue.toInt()} خصم'
        : '${discount.discountValue.toInt()} \$ خصم';

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            // شارة عرض خاص
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 10.0,
                vertical: 4.0,
              ),
              decoration: BoxDecoration(
                color: Colors.amber.shade700,
                borderRadius: BorderRadius.circular(20.0),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.local_fire_department_rounded,
                    size: 13.0,
                    color: Colors.white,
                  ),
                  SizedBox(width: 4.0),
                  Text(
                    'عرض خاص',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10.5,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            // 🛑 أزرار الأدمن الحديثة (Glassmorphic Actions) 🛑
            if (CacheHelper.isAdmin) ...[
              const SizedBox(width: 8.0),
              _AdminActionButton(
                icon: Icons.edit_rounded,
                iconColor: const Color(0xFF64B5F6),
                onTap: onEdit,
              ),
              const SizedBox(width: 4.0),
              _AdminActionButton(
                icon: Icons.delete_outline_rounded,
                iconColor: const Color(0xFFE57373),
                onTap: onDelete,
              ),
            ],
          ],
        ),

        // قيمة الخصم الكبير
        Text(
          formattedValue,
          style: const TextStyle(
            fontSize: 20.0,
            fontWeight: FontWeight.w900,
            color: Colors.white,
            shadows: [
              Shadow(
                blurRadius: 8.0,
                color: Colors.black45,
                offset: Offset(0, 2),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// 📌 ودجت زر الأكشن المصغر للأدمن
class _AdminActionButton extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final VoidCallback? onTap;

  const _AdminActionButton({
    required this.icon,
    required this.iconColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.0),
        child: Container(
          padding: const EdgeInsets.all(5.0),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(12.0),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.2),
              width: 0.8,
            ),
          ),
          child: Icon(icon, size: 14.0, color: iconColor),
        ),
      ),
    );
  }
}

// قائمة الخيارات المنبثقة للأدمن لتوفير المساحة وتجنب الازدحام
class CouponAdminPopupMenu extends StatelessWidget {
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const CouponAdminPopupMenu({super.key, this.onEdit, this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 24.0,
      width: 24.0,
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.3),
        shape: BoxShape.circle,
      ),
      child: PopupMenuButton<String>(
        padding: EdgeInsets.zero,
        icon: const Icon(
          Icons.more_vert_rounded,
          size: 15.0,
          color: Colors.white,
        ),
        onSelected: (value) {
          if (value == 'edit') onEdit?.call();
          if (value == 'delete') onDelete?.call();
        },
        itemBuilder: (context) => [
          const PopupMenuItem(
            value: 'edit',
            height: 35.0,
            child: Row(
              children: [
                Icon(Icons.edit_rounded, size: 16.0, color: Colors.blue),
                SizedBox(width: 8.0),
                Text('تعديل', style: TextStyle(fontSize: 12.0)),
              ],
            ),
          ),
          const PopupMenuItem(
            value: 'delete',
            height: 35.0,
            child: Row(
              children: [
                Icon(
                  Icons.delete_outline_rounded,
                  size: 16.0,
                  color: Colors.red,
                ),
                SizedBox(width: 8.0),
                Text(
                  'حذف',
                  style: TextStyle(fontSize: 12.0, color: Colors.red),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CouponCodeRow extends StatelessWidget {
  final String code;

  const CouponCodeRow({super.key, required this.code});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 6.0),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.25),
          width: 1.0,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'كود الخصم',
                style: TextStyle(
                  fontSize: 9.5,
                  color: Colors.white.withValues(alpha: 0.8),
                ),
              ),
              Text(
                code,
                style: const TextStyle(
                  fontSize: 15.0,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.primary,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(
                horizontal: 10.0,
                vertical: 4.0,
              ),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.0),
              ),
            ),
            onPressed: () => handleCopy(context),
            icon: const Icon(Icons.copy_rounded, size: 12.0),
            label: const Text(
              'نسخ الكود',
              style: TextStyle(fontSize: 11.0, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  void handleCopy(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    Clipboard.setData(ClipboardData(text: code));
    ToastHelper.showSuccess(
      context,
      message: 'تم نسخ الكود ($code) بنجاح! 🎉',
      l10n: l10n,
    );
  }
}

class CouponFooterRow extends StatelessWidget {
  final DateTime? validTo;

  const CouponFooterRow({super.key, required this.validTo});

  @override
  Widget build(BuildContext context) {
    final String expiryDate = validTo != null
        ? "${validTo!.year}/${validTo!.month.toString().padLeft(2, '0')}/${validTo!.day.toString().padLeft(2, '0')}"
        : '--/--/----';

    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Icon(
          Icons.access_time_rounded,
          size: 12.0,
          color: Colors.white.withValues(alpha: 0.85),
        ),
        const SizedBox(width: 4.0),
        Text(
          'متاح حتى: $expiryDate',
          style: TextStyle(
            fontSize: 10.5,
            fontWeight: FontWeight.w500,
            color: Colors.white.withValues(alpha: 0.85),
          ),
        ),
      ],
    );
  }
}
