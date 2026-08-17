import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/features/store/data/model/category_model/category_model.dart';
import 'package:al_attrash/features/store/presentation/cubit/category_cuibit/featured_category_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CategoryDropdownFormFieldBlocBuilder extends StatelessWidget {
  const CategoryDropdownFormFieldBlocBuilder({
    super.key,
    required this.selectedCategoryId,
    required this.isLoading,
    required this.onChanged, // إضافة دالة الكولباك
  });

  final int? selectedCategoryId;
  final bool isLoading;
  final ValueChanged<int?> onChanged; // استلام الدالة من الأب

  @override
  Widget build(BuildContext context) {
    ColorScheme colorScheme = Theme.of(context).colorScheme;

    return BlocBuilder<FeaturedCategoryCuibit, FeaturedCategoryState>(
      builder: (context, state) {
        List<CategoryModel> categories = [];
        bool isCategoryLoading = state is CategoryCuibitLoding;

        if (state is CategoryCuibitSuccess) {
          categories = state.categoryModel;
        } else {
          categories = BlocProvider.of<FeaturedCategoryCuibit>(
            context,
          ).category;
        }

        return CategoryDropdownFormField(
          selectedCategoryId: selectedCategoryId,
          colorScheme: colorScheme,
          categories: categories,
          isLoading: isLoading,
          isCategoryLoading: isCategoryLoading,
          onChanged: onChanged,
        );
      },
    );
  }
}

class CategoryDropdownFormField extends StatelessWidget {
  const CategoryDropdownFormField({
    super.key,
    required this.selectedCategoryId,
    required this.colorScheme,
    required this.categories,
    required this.isLoading,
    required this.isCategoryLoading,
    required this.onChanged,
  });

  final int? selectedCategoryId;
  final ColorScheme colorScheme;
  final List<CategoryModel> categories;
  final bool isLoading;
  final bool isCategoryLoading;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'القسم المخصص',
          style: AppTextStyle.textStyleTitleBold(
            context,
          ).copyWith(fontSize: 14.rW),
        ),
        AppGap.h8,
        DropdownButtonFormField<int>(
          initialValue: selectedCategoryId,
          isExpanded: true,
          icon: Icon(
            Icons.keyboard_arrow_down_rounded,
            color: colorScheme.primary,
          ),
          items: categories.map((cat) {
            return DropdownMenuItem<int>(
              value: cat.categoryId?.toInt(),
              child: Text(cat.name ?? ''),
            );
          }).toList(),
          // استدعاء الكولباك بدلاً من setState
          onChanged: isLoading || isCategoryLoading ? null : onChanged,
          validator: (val) => val == null ? 'يرجى اختيار القسم' : null,
          decoration: InputDecoration(
            hintText: isCategoryLoading
                ? 'جاري تحميل الأقسام...'
                : 'اختر القسم',
            prefixIcon: Icon(
              Icons.category_outlined,
              color: colorScheme.primary,
            ),
            filled: true,
            fillColor: colorScheme.surfaceContainerHighest.withValues(
              alpha: 0.25,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.rH),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }
}
