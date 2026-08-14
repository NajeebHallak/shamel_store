import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/features/order/data/model/order/order_model.dart';
import 'package:flutter/material.dart';

class OrderStatusCard extends StatelessWidget {
  final OrderModel order;

  const OrderStatusCard({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.all(16.rW),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(20.rW),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        children: [
          // 1️⃣ الهيدر: حالة الطلب
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'حالة الطلب',
                style: AppTextStyle.textStylelabel(context).copyWith(
                  color: colorScheme.onSurfaceVariant,
                  fontSize: 12.rW,
                ),
              ),
              _OrderStatusBadge(status: order.orderStatus),
            ],
          ),

          AppGap.h12,

          Divider(
            height: 1,
            thickness: 1,
            color: colorScheme.outlineVariant.withValues(alpha: 0.3),
          ),

          AppGap.h12,

          // 2️⃣ التفاصيل: تاريخ الطلب وطريقة الدفع
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: _OrderStatusInfoTile(
                  title: 'تاريخ الطلب',
                  value: _formatDate(order.createdAt),
                  icon: Icons.calendar_today_rounded,
                ),
              ),
              AppGap.w12,
              Expanded(
                child: _OrderStatusInfoTile(
                  title: 'طريقة الدفع',
                  value: order.paymentMethod == 1
                      ? 'عند الاستلام'
                      : 'دفع إلكتروني',
                  icon: Icons.account_balance_wallet_rounded,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatDate(String dateStr) {
    if (dateStr.isEmpty) return '';
    try {
      final dateTime = DateTime.parse(dateStr);
      return '${dateTime.year}-${dateTime.month.toString().padLeft(2, '0')}-${dateTime.day.toString().padLeft(2, '0')}';
    } catch (_) {
      return dateStr;
    }
  }
}

// =============================================================================
// 🧩 Private Sub-Widgets
// =============================================================================

/// 🏷️ شارة عرض حالة الطلب (Badge)
class _OrderStatusBadge extends StatelessWidget {
  final int status;

  const _OrderStatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    final statusConfig = _getStatusConfig(status);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.rW, vertical: 4.rH),
      decoration: BoxDecoration(
        color: statusConfig.backgroundColor,
        borderRadius: BorderRadius.circular(12.rW),
        border: Border.all(
          color: statusConfig.foregroundColor.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            statusConfig.icon,
            size: 14.rW,
            color: statusConfig.foregroundColor,
          ),
          AppGap.w6,
          Text(
            statusConfig.label,
            style: AppTextStyle.textStylelabel(context).copyWith(
              color: statusConfig.foregroundColor,
              fontSize: 11.rW,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  /// 🛠️ دالة تحويل الرقم إلى نصوص وألوان برمجية متناسقة
  _StatusConfig _getStatusConfig(int status) {
    switch (status) {
      case 0:
        return _StatusConfig(
          label: 'قيد المعالجة',
          icon: Icons.hourglass_top_rounded,
          foregroundColor: const Color(0xFFD97706), // Amber
          backgroundColor: const Color(0xFFFEF3C7),
        );
      case 1:
        return _StatusConfig(
          label: 'جاري التوصيل',
          icon: Icons.local_shipping_rounded,
          foregroundColor: const Color(0xFF2563EB), // Blue
          backgroundColor: const Color(0xFFDBEAFE),
        );
      case 2:
        return _StatusConfig(
          label: 'مكتمل',
          icon: Icons.check_circle_rounded,
          foregroundColor: const Color(0xFF16A34A), // Green
          backgroundColor: const Color(0xFFDCFCE7),
        );
      default:
        return _StatusConfig(
          label: 'غير معروف',
          icon: Icons.help_outline_rounded,
          foregroundColor: Colors.grey.shade700,
          backgroundColor: Colors.grey.shade200,
        );
    }
  }
}

/// 📦 نموذج بيانات بسيط لوصف شكل حالة الطلب
class _StatusConfig {
  final String label;
  final IconData icon;
  final Color foregroundColor;
  final Color backgroundColor;

  _StatusConfig({
    required this.label,
    required this.icon,
    required this.foregroundColor,
    required this.backgroundColor,
  });
}

/// ℹ️ ودجت عرض بند المعلومات الفرعي
class _OrderStatusInfoTile extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const _OrderStatusInfoTile({
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(8.rW),
          decoration: BoxDecoration(
            color: colorScheme.primaryContainer.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(12.rW),
          ),
          child: Icon(icon, size: 18.rW, color: colorScheme.primary),
        ),
        AppGap.w10,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTextStyle.textStylelabel(context).copyWith(
                  color: colorScheme.onSurfaceVariant,
                  fontSize: 11.rW,
                ),
              ),
              Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyle.textStyleTitleBold(
                  context,
                ).copyWith(fontSize: 13.rW),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
