import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:flutter/material.dart';

class AddEditCategorySubmitButton extends StatelessWidget {
  final bool isLoading;
  final bool isEditing;
  final VoidCallback onPressed;

  const AddEditCategorySubmitButton({
    super.key,
    required this.isLoading,
    required this.isEditing,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SizedBox(
      width: double.infinity,
      height: 56.rH,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          elevation: 3,
          shadowColor: colorScheme.primary.withValues(alpha: 0.4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18.rW),
          ),
        ),
        child: isLoading
            ? SizedBox(
                width: 24.rW,
                height: 24.rW,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: colorScheme.onPrimary,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    isEditing
                        ? Icons.check_circle_rounded
                        : Icons.add_circle_rounded,
                    size: 22.rW,
                  ),
                  AppGap.w10,
                  Text(
                    isEditing ? 'حفظ التغييرات' : 'تأكيد إضافة القسم',
                    style: AppTextStyle.textStyleTitleBold(
                      context,
                    ).copyWith(color: colorScheme.onPrimary, fontSize: 16.rW),
                  ),
                ],
              ),
      ),
    );
  }
}
