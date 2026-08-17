import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/toast_helper.dart';
import 'package:al_attrash/features/store/data/model/category_model/category_model.dart';
import 'package:al_attrash/features/store/presentation/cubit/category_cuibit/featured_category_cubit.dart';
import 'package:al_attrash/features/store/presentation/cubit/manage_category/manage_category_cubit.dart';
import 'package:al_attrash/features/store/presentation/widgets/add_edit_category_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AddEditCategoryPage extends StatefulWidget {
  final CategoryModel? categoryModel;

  const AddEditCategoryPage({super.key, this.categoryModel});

  @override
  State<AddEditCategoryPage> createState() => _AddEditCategoryPageState();
}

class _AddEditCategoryPageState extends State<AddEditCategoryPage> {
  bool get isEditing => widget.categoryModel != null;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: colorScheme.surface,
        title: Text(
          isEditing ? 'تعديل بيانات القسم' : 'إضافة قسم جديد',
          style: AppTextStyle.textStyleTitleBold(
            context,
          ).copyWith(fontSize: 18.rW, fontWeight: FontWeight.bold),
        ),
      ),
      body: BlocConsumer<ManageCategoryCubit, ManageCategoryState>(
        listener: (context, state) {
          if (state is AddCategorySuccess || state is UpdateCategorySuccess) {
            ToastHelper.showSuccess(
              context,
              message: isEditing
                  ? 'تم تحديث بيانات القسم بنجاح'
                  : 'تمت إضافة القسم الجديد بنجاح',
              l10n: AppLocalizations.of(context)!,
            );
            context.pop(true);
            BlocProvider.of<FeaturedCategoryCuibit>(context).getCategory();
          } else if (state is ManageCategoryFailure) {
            ToastHelper.showError(
              context,
              message: state.errorMessage,
              l10n: AppLocalizations.of(context)!,
            );
          }
        },
        builder: (context, state) {
          final isLoading = state is ManageCategoryLoading;

          return AddEditCategoryBody(
            categoryModel: widget.categoryModel,
            isLoading: isLoading,
          );
        },
      ),
    );
  }
}
