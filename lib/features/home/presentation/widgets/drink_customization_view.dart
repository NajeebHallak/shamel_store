import 'package:al_attrash/features/home/presentation/widgets/pull_handle_contaier.dart';
import 'package:flutter/material.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/utils/toast_helper.dart';

import 'customization_pill.dart';

class DrinkCustomizationView extends StatelessWidget {
  final String selectedDrink;
  final String drinkImage;
  final bool isFavorite;
  final String selectedSize;
  final double sugarLevel;
  final String selectedMilk;
  final List<String> addons;

  // Callbacks for interactivity (Cubit will handle logic inside these callbacks)
  final VoidCallback onBack;
  final VoidCallback onToggleFavorite;
  final Function(String) onSizeChanged;
  final Function(double) onSugarChanged;
  final Function(String) onMilkChanged;
  final Function(String, bool) onAddonToggled;
  final VoidCallback onAddToCart;

  const DrinkCustomizationView({
    super.key,
    required this.selectedDrink,
    required this.drinkImage,
    required this.isFavorite,
    required this.selectedSize,
    required this.sugarLevel,
    required this.selectedMilk,
    required this.addons,
    required this.onBack,
    required this.onToggleFavorite,
    required this.onSizeChanged,
    required this.onSugarChanged,
    required this.onMilkChanged,
    required this.onAddonToggled,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // مقبض السحب
        PullHandleContaier(colorScheme: colorScheme),
        AppGap.h16,

        // الأزرار العلوية (زر العودة وزر المفضلة)
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              icon: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                color: isFavorite ? Colors.red : colorScheme.onSurfaceVariant,
              ),
              onPressed: () {
                onToggleFavorite();
                if (!isFavorite) {
                  // إذا كانت الحالة القادمة هي "مفضلة"، نظهر الرسالة
                  ToastHelper.showSuccess(
                    context,
                    message: 'تمت الإضافة إلى مفضلتك لتطلبه بضغطة زر لاحقاً! ☕',
                    l10n: AppLocalizations.of(context)!,
                  );
                }
              },
            ),
            IconButton(icon: const Icon(Icons.arrow_back), onPressed: onBack),
          ],
        ),

        // صورة المشروب والعنوان
        Center(
          child: CircleAvatar(
            radius: 50.rW,
            backgroundColor: colorScheme.primaryContainer,
            backgroundImage: NetworkImage(drinkImage),
          ),
        ),
        AppGap.h16,
        Text(
          'تشكيل مشروبك: $selectedDrink',
          style: AppTextStyle.textStyleTitleBold(
            context,
          ).copyWith(fontSize: 20),
          textAlign: TextAlign.center,
        ),
        AppGap.h24,

        // حجم المشروب
        Text('حجم المشروب', style: AppTextStyle.textStyleTitleBold(context)),
        AppGap.h10,
        Wrap(
          spacing: 12.rW,
          children: ['صغير', 'متوسط', 'كبير'].map((size) {
            return CustomizationPill(
              text: size,
              isSelected: selectedSize == size,
              onTap: () => onSizeChanged(size),
            );
          }).toList(),
        ),
        AppGap.h24,

        // السكر
        Text('السكر', style: AppTextStyle.textStyleTitleBold(context)),
        AppGap.h10,
        SliderTheme(
          data: SliderThemeData(
            activeTrackColor: colorScheme.primary,
            inactiveTrackColor: colorScheme.primaryContainer,
            thumbColor: colorScheme.primary,
            trackHeight: 4.rH,
          ),
          child: Slider(
            value: sugarLevel,
            min: 0,
            max: 4,
            divisions: 4,
            onChanged: onSugarChanged,
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.rW),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: ['خالي', 'خفيف', 'متوسط', 'كثير', 'زيادة'].map((label) {
              return Text(label, style: AppTextStyle.textStylelabel(context));
            }).toList(),
          ),
        ),
        AppGap.h24,

        // الحليب
        Text('الحليب', style: AppTextStyle.textStyleTitleBold(context)),
        AppGap.h10,
        Wrap(
          spacing: 8.rW,
          runSpacing: 8.rH,
          children: ['كامل', 'خالي الدسم', 'شوفان', 'لوز'].map((milk) {
            return CustomizationPill(
              text: milk,
              isSelected: selectedMilk == milk,
              onTap: () => onMilkChanged(milk),
            );
          }).toList(),
        ),
        AppGap.h24,

        // إضافات
        Text('إضافات', style: AppTextStyle.textStyleTitleBold(context)),
        AppGap.h10,
        Wrap(
          spacing: 16.rW,
          runSpacing: 8.rH,
          children: ['نستلة', 'شيري', 'كريمة'].map((addon) {
            final isAddonSelected = addons.contains(addon);
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 24.rW,
                  height: 24.rW,
                  child: Checkbox(
                    value: isAddonSelected,
                    activeColor: colorScheme.primary,
                    onChanged: (val) {
                      if (val != null) onAddonToggled(addon, val);
                    },
                  ),
                ),
                AppGap.w8,
                Text(addon, style: AppTextStyle.textStyleTitle(context)),
              ],
            );
          }).toList(),
        ),
        AppGap.h30,

        // المجموع والزر
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('المجموع', style: AppTextStyle.textStyleTitleBold(context)),
            Text(
              '٣.٠٠ د.أ',
              style: AppTextStyle.textStyleTitleBold(
                context,
              ).copyWith(color: colorScheme.primary),
            ),
          ],
        ),
        AppGap.h16,
        ElevatedButton(
          onPressed: onAddToCart,
          style: ElevatedButton.styleFrom(
            backgroundColor: colorScheme.primary,
            minimumSize: Size(double.infinity, Consts.kHeightButtonsTitle),
            shape: RoundedRectangleBorder(borderRadius: Consts.kBorderRadius),
          ),
          child: Text(
            'أضف للسلة',
            style: AppTextStyle.textStyleTitleBold(
              context,
            ).copyWith(color: colorScheme.onPrimary),
          ),
        ),
        AppGap.h20,
      ],
    );
  }
}
