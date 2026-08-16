// Request Model لإرسال البيانات عند الإضافة والتعديل
class DiscountRequestModel {
  final int discountId;
  final String code;
  final int discountType; // 0 = Percentage %, 1 = Fixed Amount
  final double discountValue;
  final DateTime? validFrom;
  final DateTime? validTo;
  final bool isActive;
  final int usedCount;
  final int maxUses;

  DiscountRequestModel({
    this.discountId = 0,
    required this.code,
    required this.discountType,
    required this.discountValue,
    this.validFrom,
    this.validTo,
    this.isActive = true,
    this.usedCount = 0,
    required this.maxUses,
  });

  Map<String, dynamic> toJson() {
    return {
      'discount_ID': discountId,
      'code': code,
      'discountType': discountType,
      'discountValue': discountValue,
      'validFrom': validFrom?.toIso8601String(),
      'validTo': validTo?.toIso8601String(),
      'isActive': isActive,
      'usedCount': usedCount,
      'maxUses': maxUses,
    };
  }
}
