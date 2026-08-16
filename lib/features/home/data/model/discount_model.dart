class DiscountModel {
  final int discountId;
  final String code;
  final int discountType; // 0 = Percentage %, 1 = Fixed Amount
  final double discountValue;
  final DateTime? validFrom;
  final DateTime? validTo;
  final bool isActive;
  final int usedCount;
  final int maxUses;

  DiscountModel({
    required this.discountId,
    required this.code,
    required this.discountType,
    required this.discountValue,
    this.validFrom,
    this.validTo,
    required this.isActive,
    required this.usedCount,
    required this.maxUses,
  });

  factory DiscountModel.fromJson(Map<String, dynamic> json) {
    return DiscountModel(
      discountId: json['discount_ID'] ?? json['discountId'] ?? 0,
      code: json['code'] ?? '',
      discountType: json['discountType'] ?? 0,
      discountValue: (json['discountValue'] ?? 0).toDouble(),
      validFrom: json['validFrom'] != null
          ? DateTime.tryParse(json['validFrom'])
          : null,
      validTo: json['validTo'] != null
          ? DateTime.tryParse(json['validTo'])
          : null,
      isActive: json['isActive'] ?? true,
      usedCount: json['usedCount'] ?? 0,
      maxUses: json['maxUses'] ?? 0,
    );
  }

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
