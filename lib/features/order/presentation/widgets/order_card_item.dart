// import 'package:al_attrash/core/constants/app_responsive_constants.dart';
// import 'package:al_attrash/core/router/app_page_name.dart';
// import 'package:al_attrash/core/utils/app_text_style.dart';
// import 'package:al_attrash/core/utils/confirm_delete_dialog.dart';
// import 'package:al_attrash/features/order/data/model/order/order_model.dart';
// import 'package:al_attrash/features/order/presentation/cubit/deleteorder/deleteorder_cubit.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:go_router/go_router.dart';

// /// 💳 البطاقة الرئيسية لعرض الطلب
// class OrderCardItem extends StatelessWidget {
//   final OrderModel orderModel;
//   final int orderNumber;

//   const OrderCardItem({
//     super.key,
//     required this.orderModel,
//     required this.orderNumber,
//   });

//   String _formatDate(String rawDate) {
//     if (rawDate.contains('T')) {
//       return rawDate.split('T').first;
//     }
//     return rawDate;
//   }

//   @override
//   Widget build(BuildContext context) {
//     final colorScheme = Theme.of(context).colorScheme;

//     return Container(
//       margin: EdgeInsets.symmetric(vertical: 8.rH),
//       decoration: BoxDecoration(
//         color: colorScheme.surface,
//         borderRadius: BorderRadius.circular(AppRadius.r20.rW),
//         border: Border.all(
//           color: colorScheme.outlineVariant.withValues(alpha: 0.5),
//           width: 1.2,
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: colorScheme.shadow.withValues(alpha: 0.04),
//             blurRadius: 16,
//             offset: const Offset(0, 6),
//           ),
//         ],
//       ),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(AppRadius.r20.rW),
//         child: Material(
//           color: Colors.transparent,
//           child: InkWell(
//             onTap: () {
//               GoRouter.of(context).pushReplacement(
//                 AppPageName.OrderDetailsPage,
//                 extra: orderModel,
//               );
//             },
//             child: Stack(
//               children: [
//                 // 🌟 الشريط الجانبي الملون الديناميكي حسب الحالة
//                 SideAccentBar(status: orderModel.orderStatus),

//                 Padding(
//                   padding: EdgeInsets.fromLTRB(16.rW, 16.rH, 20.rW, 12.rH),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // 1️⃣ الهيدر (رقم الطلب والحالة وزر الحذف)
//                       _OrderCardHeader(
//                         orderNumber: orderNumber,
//                         orderId: orderModel.id, // تم تمرير id الطلب للحذف
//                         status: orderModel.orderStatus,
//                       ),

//                       AppGap.h12,

//                       Divider(
//                         height: 1,
//                         thickness: 1,
//                         color: colorScheme.outlineVariant.withValues(
//                           alpha: 0.3,
//                         ),
//                       ),

//                       AppGap.h12,

//                       // 2️⃣ المحتوى (التفاصيل والكلفة)
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         crossAxisAlignment: CrossAxisAlignment.end,
//                         children: [
//                           Expanded(
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 _OrderInfoRow(
//                                   icon: Icons.calendar_today_outlined,
//                                   title: 'تاريخ الطلب: ',
//                                   value: _formatDate(orderModel.createdAt),
//                                 ),
//                                 AppGap.h8,
//                                 _OrderInfoRow(
//                                   icon: Icons.inventory_2_outlined,
//                                   title: 'إجمالي المنتجات: ',
//                                   value:
//                                       '${orderModel.orderItems.length} عناصر',
//                                 ),
//                               ],
//                             ),
//                           ),

//                           AppGap.w12,

//                           // كبسولة السعر
//                           _OrderPriceBadge(
//                             amount: '${orderModel.totalAmount} \$',
//                           ),
//                         ],
//                       ),

//                       AppGap.h12,

//                       // 3️⃣ الشريط السفلي للتفاصيل
//                       const _OrderCardFooter(),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// // =============================================================================
// // 🧩 Private Sub-Widgets (الودجات الفرعية المعزولة)
// // =============================================================================

// /// 🎨 الشريط الجانبي الملون
// class SideAccentBar extends StatelessWidget {
//   final int status;

//   const SideAccentBar({super.key, required this.status});

//   @override
//   Widget build(BuildContext context) {
//     final statusConfig = _StatusConfig.fromStatus(status);

//     return Positioned(
//       top: 0,
//       bottom: 0,
//       right: 0,
//       child: Container(
//         width: 5.rW,
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//             colors: [
//               statusConfig.color,
//               statusConfig.color.withValues(alpha: 0.4),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// /// 📋 هيدر البطاقة (عنوان الطلب، الحالة، وزر الحذف)
// class _OrderCardHeader extends StatelessWidget {
//   final int orderNumber;
//   final int orderId;
//   final int status;

//   const _OrderCardHeader({
//     required this.orderNumber,
//     required this.orderId,
//     required this.status,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final colorScheme = Theme.of(context).colorScheme;
//     final statusConfig = _StatusConfig.fromStatus(status);

//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Row(
//           children: [
//             Container(
//               padding: EdgeInsets.all(8.rW),
//               decoration: BoxDecoration(
//                 color: colorScheme.primaryContainer.withValues(alpha: 0.5),
//                 shape: BoxShape.circle,
//               ),
//               child: Icon(
//                 Icons.receipt_long_rounded,
//                 size: 18.rW,
//                 color: colorScheme.primary,
//               ),
//             ),
//             AppGap.w10,
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   'الطلب رقم #${orderNumber + 1}',
//                   style: AppTextStyle.textStyleTitleBold(
//                     context,
//                   ).copyWith(fontSize: 15.rSp, fontWeight: FontWeight.bold),
//                 ),
//                 Text(
//                   statusConfig.label,
//                   style: AppTextStyle.textStylelabel(context).copyWith(
//                     fontSize: 10.rSp,
//                     color: statusConfig.color,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),

//         Row(
//           children: [
//             // 🏷️ شارة حالة الطلب الجانبية (Badge)
//             Container(
//               padding: EdgeInsets.symmetric(horizontal: 8.rW, vertical: 4.rH),
//               decoration: BoxDecoration(
//                 color: statusConfig.bgColor,
//                 borderRadius: BorderRadius.circular(AppRadius.r8.rW),
//               ),
//               child: Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Icon(
//                     statusConfig.icon,
//                     size: 12.rW,
//                     color: statusConfig.color,
//                   ),
//                   AppGap.w4,
//                   Text(
//                     statusConfig.label,
//                     style: AppTextStyle.textStylelabel(context).copyWith(
//                       fontSize: 10.rSp,
//                       color: statusConfig.color,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             AppGap.w8,

//             // 🗑️ زر حذف الطلب مع أيقونة ونص
//             InkWell(
//               onTap: () {
//                 ConfirmDeleteDialog.show(
//                   context,
//                   content:
//                       'هل أنت تأكد من رغبتك في حذف هذا الطلب؟ لا يمكنك التراجع عن هذه الخطوة.',
//                   onConfirm: () {
//                     // 🚀 استدعاء الكيوبت لحذف الطلب
//                     BlocProvider.of<DeleteOrderCubit>(
//                       context,
//                     ).deleteOrder(orderId: orderId);
//                     GoRouter.of(context).pop();
//                   },
//                 );
//               },
//               borderRadius: BorderRadius.circular(AppRadius.r8.rW),
//               child: Container(
//                 padding: EdgeInsets.symmetric(horizontal: 8.rW, vertical: 4.rH),
//                 decoration: BoxDecoration(
//                   color: colorScheme.errorContainer.withValues(alpha: 0.4),
//                   borderRadius: BorderRadius.circular(AppRadius.r8.rW),
//                   border: Border.all(
//                     color: colorScheme.error.withValues(alpha: 0.3),
//                   ),
//                 ),
//                 child: Row(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Icon(
//                       Icons.delete_outline_rounded,
//                       size: 14.rW,
//                       color: colorScheme.error,
//                     ),
//                     AppGap.w4,
//                     Text(
//                       'حذف الطلب',
//                       style: AppTextStyle.textStylelabel(context).copyWith(
//                         fontSize: 10.rSp,
//                         color: colorScheme.error,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ],
//     );
//   }
// }

// /// 🔖 ودجت أسطر المعلومات التفصيلية
// class _OrderInfoRow extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final String value;

//   const _OrderInfoRow({
//     required this.icon,
//     required this.title,
//     required this.value,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final colorScheme = Theme.of(context).colorScheme;

//     return Row(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         Icon(
//           icon,
//           size: 14.rW,
//           color: colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
//         ),
//         AppGap.w6,
//         RichText(
//           maxLines: 1,
//           overflow: TextOverflow.ellipsis,
//           text: TextSpan(
//             style: AppTextStyle.textStylelabel(
//               context,
//             ).copyWith(fontSize: 11.rSp, color: colorScheme.onSurfaceVariant),
//             children: [
//               TextSpan(
//                 text: title,
//                 style: const TextStyle(fontWeight: FontWeight.normal),
//               ),
//               TextSpan(
//                 text: value,
//                 style: const TextStyle(fontWeight: FontWeight.bold),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }

// /// 💵 كبسولة السعر
// class _OrderPriceBadge extends StatelessWidget {
//   final String amount;

//   const _OrderPriceBadge({required this.amount});

//   @override
//   Widget build(BuildContext context) {
//     final colorScheme = Theme.of(context).colorScheme;

//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: 14.rW, vertical: 8.rH),
//       decoration: BoxDecoration(
//         color: colorScheme.primaryContainer.withValues(alpha: 0.6),
//         borderRadius: BorderRadius.circular(AppRadius.r12.rW),
//         border: Border.all(color: colorScheme.primary.withValues(alpha: 0.2)),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           Text(
//             'المبلغ الكلي',
//             style: AppTextStyle.textStylelabel(context).copyWith(
//               fontSize: 9.rSp,
//               color: colorScheme.onPrimaryContainer.withValues(alpha: 0.8),
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//           2.hGap,
//           Text(
//             amount,
//             style: AppTextStyle.textStyleTitleBold(context).copyWith(
//               fontSize: 16.rSp,
//               color: colorScheme.onPrimaryContainer,
//               height: 1.1,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// /// 🔗 شريط زر التفاصيل السفلي
// class _OrderCardFooter extends StatelessWidget {
//   const _OrderCardFooter();

//   @override
//   Widget build(BuildContext context) {
//     final colorScheme = Theme.of(context).colorScheme;

//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: 10.rW, vertical: 6.rH),
//       decoration: BoxDecoration(
//         color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
//         borderRadius: BorderRadius.circular(AppRadius.r8.rW),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             'عرض تفاصيل الطلب',
//             style: AppTextStyle.textStylelabel(context).copyWith(
//               fontSize: 11.rSp,
//               color: colorScheme.primary,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           Icon(
//             Icons.arrow_back_ios_new_rounded,
//             size: 12.rW,
//             color: colorScheme.primary,
//           ),
//         ],
//       ),
//     );
//   }
// }

// // =============================================================================
// // ⚙️ Helper Class (إعدادات حالات الطلب الثلاث)
// // =============================================================================

// class _StatusConfig {
//   final String label;
//   final IconData icon;
//   final Color color;
//   final Color bgColor;

//   const _StatusConfig({
//     required this.label,
//     required this.icon,
//     required this.color,
//     required this.bgColor,
//   });

//   factory _StatusConfig.fromStatus(int status) {
//     switch (status) {
//       case 0:
//         return const _StatusConfig(
//           label: 'قيد المعالجة',
//           icon: Icons.hourglass_top_rounded,
//           color: Color(0xFFD97706),
//           bgColor: Color(0xFFFEF3C7),
//         );
//       case 1:
//         return const _StatusConfig(
//           label: 'جاري التوصيل',
//           icon: Icons.local_shipping_rounded,
//           color: Color(0xFF2563EB),
//           bgColor: Color(0xFFDBEAFE),
//         );
//       case 2:
//         return const _StatusConfig(
//           label: 'مكتمل وجاهز',
//           icon: Icons.check_circle_rounded,
//           color: Color(0xFF16A34A),
//           bgColor: Color(0xFFDCFCE7),
//         );
//       default:
//         return const _StatusConfig(
//           label: 'غير معروف',
//           icon: Icons.help_outline_rounded,
//           color: Colors.grey,
//           bgColor: Color(0xFFF3F4F6),
//         );
//     }
//   }
// }
import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/router/app_page_name.dart';
import 'package:al_attrash/core/services/cache_helper.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/confirm_delete_dialog.dart';
import 'package:al_attrash/features/order/data/model/order/order_model.dart';
import 'package:al_attrash/features/order/presentation/cubit/deleteorder/deleteorder_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// 💳 البطاقة الرئيسية لعرض الطلب
class OrderCardItem extends StatelessWidget {
  final OrderModel orderModel;
  final int orderNumber;
  final ValueChanged<int>? onStatusChanged;

  const OrderCardItem({
    super.key,
    required this.orderModel,
    required this.orderNumber,
    this.onStatusChanged,
  });

  String _formatDate(String rawDate) {
    if (rawDate.contains('T')) {
      return rawDate.split('T').first;
    }
    return rawDate;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      margin: EdgeInsets.symmetric(vertical: 8.rH),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.r20.rW),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.5),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.04),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.r20.rW),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              GoRouter.of(context).pushReplacement(
                AppPageName.OrderDetailsPage,
                extra: orderModel,
              );
            },
            child: Stack(
              children: [
                // 🌟 الشريط الجانبي الملون الديناميكي حسب الحالة
                SideAccentBar(status: orderModel.orderStatus),

                Padding(
                  padding: EdgeInsets.fromLTRB(16.rW, 16.rH, 20.rW, 12.rH),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 1️⃣ الهيدر (رقم الطلب والحالة وزر الحذف)
                      _OrderCardHeader(
                        orderNumber: orderNumber,
                        orderId: orderModel.id,
                        status: orderModel.orderStatus,
                        onStatusChanged: onStatusChanged,
                      ),

                      AppGap.h12,

                      Divider(
                        height: 1,
                        thickness: 1,
                        color: colorScheme.outlineVariant.withValues(
                          alpha: 0.3,
                        ),
                      ),

                      AppGap.h12,

                      // 2️⃣ المحتوى (التفاصيل والكلفة)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // 👤 إظهار اسم المستخدم للآدمن فقط
                                if (CacheHelper.isAdmin &&
                                    orderModel.userName != null) ...[
                                  _OrderInfoRow(
                                    icon: Icons.person_outline_rounded,
                                    title: 'المستخدم: ',
                                    value: orderModel.userName!,
                                  ),
                                  AppGap.h8,
                                ],
                                _OrderInfoRow(
                                  icon: Icons.calendar_today_outlined,
                                  title: 'تاريخ الطلب: ',
                                  value: _formatDate(orderModel.createdAt),
                                ),
                                AppGap.h8,
                                _OrderInfoRow(
                                  icon: Icons.inventory_2_outlined,
                                  title: 'إجمالي المنتجات: ',
                                  value:
                                      '${orderModel.orderItems.length} عناصر',
                                ),
                              ],
                            ),
                          ),

                          AppGap.w12,

                          // كبسولة السعر
                          _OrderPriceBadge(
                            amount: '${orderModel.totalAmount} \$',
                          ),
                        ],
                      ),

                      AppGap.h12,

                      // 3️⃣ الشريط السفلي للتفاصيل
                      const _OrderCardFooter(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// 🧩 Private Sub-Widgets (الودجات الفرعية المعزولة)
// =============================================================================

/// 🎨 الشريط الجانبي الملون
class SideAccentBar extends StatelessWidget {
  final int status;

  const SideAccentBar({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final statusConfig = _StatusConfig.fromStatus(status);

    return Positioned(
      top: 0,
      bottom: 0,
      right: 0,
      child: Container(
        width: 5.rW,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              statusConfig.color,
              statusConfig.color.withValues(alpha: 0.4),
            ],
          ),
        ),
      ),
    );
  }
}

/// 📋 هيدر البطاقة (معالج لتجنب Overflow)
class _OrderCardHeader extends StatelessWidget {
  final int orderNumber;
  final int orderId;
  final int status;
  final ValueChanged<int>? onStatusChanged;

  const _OrderCardHeader({
    required this.orderNumber,
    required this.orderId,
    required this.status,
    this.onStatusChanged,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final statusConfig = _StatusConfig.fromStatus(status);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // 1️⃣ الجزء الأيمن (الأيقونة والعنوان) ملفوف بـ Expanded لمنع Overflow
        Expanded(
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(6.rW),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer.withValues(alpha: 0.5),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.receipt_long_rounded,
                  size: 16.rW,
                  color: colorScheme.primary,
                ),
              ),
              AppGap.w6,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'الطلب رقم #${orderNumber + 1}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.textStyleTitleBold(
                        context,
                      ).copyWith(fontSize: 14.rSp, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      statusConfig.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.textStylelabel(context).copyWith(
                        fontSize: 10.rSp,
                        color: statusConfig.color,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        AppGap.w4,

        // 2️⃣ الجزء الأيسر (الـ Dropdown وزر الحذف)
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (CacheHelper.isAdmin)
              DropdownButtonHideUnderline(
                child: DropdownButton<int>(
                  value: status,
                  isDense: true,
                  padding: EdgeInsets.zero,
                  icon: Icon(
                    Icons.arrow_drop_down_rounded,
                    color: statusConfig.color,
                    size: 16.rW,
                  ),
                  borderRadius: BorderRadius.circular(AppRadius.r12.rW),
                  elevation: 3,
                  onChanged: (newStatus) {
                    if (newStatus != null && onStatusChanged != null) {
                      onStatusChanged!(newStatus);
                    }
                  },
                  items: const [
                    DropdownMenuItem(value: 0, child: _StatusBadge(status: 0)),
                    DropdownMenuItem(value: 1, child: _StatusBadge(status: 1)),
                    DropdownMenuItem(value: 2, child: _StatusBadge(status: 2)),
                  ],
                ),
              )
            else
              _StatusBadge(status: status),

            AppGap.w4,

            // 🗑️ زر حذف الطلب
            InkWell(
              onTap: () {
                ConfirmDeleteDialog.show(
                  context,
                  content:
                      'هل أنت تأكد من رغبتك في حذف هذا الطلب؟ لا يمكنك التراجع عن هذه الخطوة.',
                  onConfirm: () {
                    BlocProvider.of<DeleteOrderCubit>(
                      context,
                    ).deleteOrder(orderId: orderId);
                    GoRouter.of(context).pop();
                  },
                );
              },
              borderRadius: BorderRadius.circular(AppRadius.r8.rW),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 6.rW, vertical: 4.rH),
                decoration: BoxDecoration(
                  color: colorScheme.errorContainer.withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(AppRadius.r8.rW),
                  border: Border.all(
                    color: colorScheme.error.withValues(alpha: 0.3),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.delete_outline_rounded,
                      size: 13.rW,
                      color: colorScheme.error,
                    ),
                    AppGap.w2,
                    Text(
                      'حذف',
                      style: AppTextStyle.textStylelabel(context).copyWith(
                        fontSize: 9.rSp,
                        color: colorScheme.error,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// 🏷️ ودجت شارة الحالة
class _StatusBadge extends StatelessWidget {
  final int status;

  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    final statusConfig = _StatusConfig.fromStatus(status);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 6.rW, vertical: 3.rH),
      decoration: BoxDecoration(
        color: statusConfig.bgColor,
        borderRadius: BorderRadius.circular(AppRadius.r8.rW),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(statusConfig.icon, size: 11.rW, color: statusConfig.color),
          AppGap.w2,
          Text(
            statusConfig.label,
            style: AppTextStyle.textStylelabel(context).copyWith(
              fontSize: 9.rSp,
              color: statusConfig.color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

/// 🔖 ودجت أسطر المعلومات التفصيلية
class _OrderInfoRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _OrderInfoRow({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: 14.rW,
          color: colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
        ),
        AppGap.w6,
        Expanded(
          child: RichText(
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            text: TextSpan(
              style: AppTextStyle.textStylelabel(
                context,
              ).copyWith(fontSize: 11.rSp, color: colorScheme.onSurfaceVariant),
              children: [
                TextSpan(
                  text: title,
                  style: const TextStyle(fontWeight: FontWeight.normal),
                ),
                TextSpan(
                  text: value,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// 💵 كبسولة السعر
class _OrderPriceBadge extends StatelessWidget {
  final String amount;

  const _OrderPriceBadge({required this.amount});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.rW, vertical: 6.rH),
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(AppRadius.r12.rW),
        border: Border.all(color: colorScheme.primary.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'المبلغ الكلي',
            style: AppTextStyle.textStylelabel(context).copyWith(
              fontSize: 9.rSp,
              color: colorScheme.onPrimaryContainer.withValues(alpha: 0.8),
              fontWeight: FontWeight.w600,
            ),
          ),
          2.hGap,
          Text(
            amount,
            style: AppTextStyle.textStyleTitleBold(context).copyWith(
              fontSize: 15.rSp,
              color: colorScheme.onPrimaryContainer,
              height: 1.1,
            ),
          ),
        ],
      ),
    );
  }
}

/// 🔗 شريط زر التفاصيل السفلي
class _OrderCardFooter extends StatelessWidget {
  const _OrderCardFooter();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.rW, vertical: 6.rH),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(AppRadius.r8.rW),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'عرض تفاصيل الطلب',
            style: AppTextStyle.textStylelabel(context).copyWith(
              fontSize: 11.rSp,
              color: colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
          Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 12.rW,
            color: colorScheme.primary,
          ),
        ],
      ),
    );
  }
}

// =============================================================================
// ⚙️ Helper Class
// =============================================================================

class _StatusConfig {
  final String label;
  final IconData icon;
  final Color color;
  final Color bgColor;

  const _StatusConfig({
    required this.label,
    required this.icon,
    required this.color,
    required this.bgColor,
  });

  factory _StatusConfig.fromStatus(int status) {
    switch (status) {
      case 0:
        return const _StatusConfig(
          label: 'قيد المعالجة',
          icon: Icons.hourglass_top_rounded,
          color: Color(0xFFD97706),
          bgColor: Color(0xFFFEF3C7),
        );
      case 1:
        return const _StatusConfig(
          label: 'جاري التوصيل',
          icon: Icons.local_shipping_rounded,
          color: Color(0xFF2563EB),
          bgColor: Color(0xFFDBEAFE),
        );
      case 2:
        return const _StatusConfig(
          label: 'مكتمل',
          icon: Icons.check_circle_rounded,
          color: Color(0xFF16A34A),
          bgColor: Color(0xFFDCFCE7),
        );
      default:
        return const _StatusConfig(
          label: 'غير معروف',
          icon: Icons.help_outline_rounded,
          color: Colors.grey,
          bgColor: Color(0xFFF3F4F6),
        );
    }
  }
}
