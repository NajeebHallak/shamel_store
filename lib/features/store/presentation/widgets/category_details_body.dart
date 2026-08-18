import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/router/app_page_name.dart';
import 'package:al_attrash/core/services/cache_helper.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/confirm_delete_dialog.dart';
import 'package:al_attrash/features/store/data/model/category_model/category_model.dart';
import 'package:al_attrash/features/store/data/model/prodyct_model/product_model.dart';
import 'package:al_attrash/features/store/presentation/cubit/categorydetails/categorydetails_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class CategoryDetailsBody extends StatelessWidget {
  final CategoryModel category;
  final List<ProductModel> products;

  const CategoryDetailsBody({
    super.key,
    required this.category,
    required this.products,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        // 🌟 App Bar أنيق يتمدد مع الخلفية والـ Navigation
        SliverAppBar(
          expandedHeight: 80.rH,
          floating: true,
          pinned: true,
          elevation: 0,
          scrolledUnderElevation: 0,
          backgroundColor: colorScheme.surface,
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 20.rW,
              color: colorScheme.onSurface,
            ),
            onPressed: () => GoRouter.of(context).pop(),
          ),
          title: Text(
            category.name ?? 'تفاصيل القسم',
            style: AppTextStyle.textStyleTitleBold(
              context,
            ).copyWith(fontSize: 18.rW),
          ),
          centerTitle: true,
        ),

        // 🌟 بطاقة تفاصيل القسم العائمة
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.rW, vertical: 8.rH),
            child: CategoryDetailsHeaderCard(
              category: category,
              productsCount: products.length,
              onEdit: () => _navigateToEditCategory(context, category),
              onDelete: () => _showDeleteConfirmation(context, category),
            ),
          ),
        ),

        // 🏷️ عنوان قسم المنتجات
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(20.rW, 20.rH, 20.rW, 12.rH),
            child: Row(
              children: [
                Container(
                  width: 4.rW,
                  height: 18.rH,
                  decoration: BoxDecoration(
                    color: colorScheme.primary,
                    borderRadius: BorderRadius.circular(4.rW),
                  ),
                ),
                AppGap.w8,
                Text(
                  'منتجات القسم',
                  style: AppTextStyle.textStyleTitleBold(
                    context,
                  ).copyWith(fontSize: 16.rW),
                ),
              ],
            ),
          ),
        ),

        // 🛍️ شبكة المنتجات أو الحالة الفارغة
        if (products.isEmpty)
          const SliverFillRemaining(
            hasScrollBody: false,
            child: CategoryDetailsEmptyState(),
          )
        else
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 16.rW, vertical: 8.rH),
            sliver: SliverGrid(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 14.rH,
                crossAxisSpacing: 14.rW,
                childAspectRatio: 0.72,
              ),
              delegate: SliverChildBuilderDelegate((context, index) {
                return CategoryProductCard(product: products[index]);
              }, childCount: products.length),
            ),
          ),
      ],
    );
  }

  // ✏️ التنقل لصفحة التعديل
  void _navigateToEditCategory(BuildContext context, CategoryModel category) {
    GoRouter.of(
      context,
    ).pushReplacement(AppPageName.AddEditCategoryPage, extra: category);
  }

  // 🗑️ الحوار الحصري لتأكيد الحذف
  void _showDeleteConfirmation(BuildContext context, CategoryModel category) {
    ConfirmDeleteDialog.show(
      context,
      title: 'حذف القسم',
      content:
          'هل أنت تأكد من رغبتك في حذف قسم "${category.name}"؟ لن تتمكن من استعادة البيانات لاحقاً.',
      onConfirm: () {
        BlocProvider.of<CategoryDetailsCubit>(
          context,
        ).deleteCategory(category.categoryId!);
      },
    );
  }
}

////////////////////
///
///

class CategoryDetailsEmptyState extends StatelessWidget {
  const CategoryDetailsEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.rW),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(24.rW),
              decoration: BoxDecoration(
                color: colorScheme.primary.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.inventory_2_outlined,
                size: 56.rW,
                color: colorScheme.primary.withValues(alpha: 0.7),
              ),
            ),
            AppGap.h16,
            Text(
              'لا يوجد منتجات حالياً',
              style: AppTextStyle.textStyleTitleBold(
                context,
              ).copyWith(fontSize: 16.rW),
            ),
            AppGap.h6,
            Text(
              'لم يتم إضافة أي منتجات إلى هذا القسم بعد',
              textAlign: TextAlign.center,
              style: AppTextStyle.textStylelabel(
                context,
              ).copyWith(fontSize: 12.rW, color: colorScheme.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}

//////////////
///
///

class CategoryProductCard extends StatelessWidget {
  final ProductModel product;

  const CategoryProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(22.rW),
        border: Border.all(color: colorScheme.outline.withValues(alpha: 0.12)),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.04),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🖼️ صورة المنتج
          Expanded(
            child: Stack(
              children: [
                Positioned.fill(
                  child: product.imageUrl.isNotEmpty
                      ? Image.network(
                          product.imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) =>
                              _buildPlaceholder(colorScheme),
                        )
                      : _buildPlaceholder(colorScheme),
                ),
                Positioned(
                  top: 8.rH,
                  left: 8.rW,
                  child: Container(
                    padding: EdgeInsets.all(6.rW),
                    decoration: BoxDecoration(
                      color: colorScheme.surface.withValues(alpha: 0.85),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 12.rW,
                      color: colorScheme.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // 🏷️ تفاصيل المنتج
          Padding(
            padding: EdgeInsets.all(12.rW),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.textStyleTitleBold(
                    context,
                  ).copyWith(fontSize: 14.rW),
                ),
                AppGap.h6,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${product.price} ل.س',
                      style: AppTextStyle.textStyleTitleBold(
                        context,
                      ).copyWith(color: colorScheme.primary, fontSize: 13.rW),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlaceholder(ColorScheme colorScheme) {
    return Container(
      color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.4),
      child: Center(
        child: Icon(
          Icons.image_outlined,
          color: colorScheme.outline.withValues(alpha: 0.5),
          size: 32.rW,
        ),
      ),
    );
  }
}

//////////////
///

class CategoryDetailsHeaderCard extends StatelessWidget {
  final CategoryModel category;
  final int productsCount;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const CategoryDetailsHeaderCard({
    super.key,
    required this.category,
    required this.productsCount,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.rW),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            colorScheme.surface,
            colorScheme.primaryContainer.withValues(alpha: 0.25),
          ],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        borderRadius: BorderRadius.circular(28.rW),
        border: Border.all(
          color: colorScheme.primary.withValues(alpha: 0.15),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.06),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Row: اسم القسم + أزرار التعديل والحذف
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      category.name ?? '',
                      style: AppTextStyle.textStyleTitleBold(
                        context,
                      ).copyWith(fontSize: 22.rW, color: colorScheme.onSurface),
                    ),
                    AppGap.h8,
                    // Badge عدد المنتجات
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.rW,
                        vertical: 4.rH,
                      ),
                      decoration: BoxDecoration(
                        color: colorScheme.primary.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(20.rW),
                        border: Border.all(
                          color: colorScheme.primary.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.inventory_2_rounded,
                            size: 14.rW,
                            color: colorScheme.primary,
                          ),
                          AppGap.w6,
                          Text(
                            '$productsCount منتج',
                            style: AppTextStyle.textStyleTitleBold(context)
                                .copyWith(
                                  fontSize: 12.rW,
                                  color: colorScheme.primary,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              AppGap.w12,
              // أزرار التحكّم السريعة (Edit & Delete)
              if (CacheHelper.isAdmin) ...[
                Row(
                  children: [
                    _ActionButton(
                      icon: Icons.edit_rounded,
                      color: colorScheme.primary,
                      backgroundColor: colorScheme.primary.withValues(
                        alpha: 0.1,
                      ),
                      onTap: onEdit,
                      tooltip: 'تعديل القسم',
                    ),
                    AppGap.w8,
                    _ActionButton(
                      icon: Icons.delete_outline_rounded,
                      color: colorScheme.error,
                      backgroundColor: colorScheme.error.withValues(alpha: 0.1),
                      onTap: onDelete,
                      tooltip: 'حذف القسم',
                    ),
                  ],
                ),
              ],
            ],
          ),

          if (category.description != null &&
              category.description!.isNotEmpty) ...[
            AppGap.h16,
            Divider(color: colorScheme.outline.withValues(alpha: 0.15)),
            AppGap.h8,
            Text(
              category.description!,
              style: AppTextStyle.textStylelabel(context).copyWith(
                fontSize: 13.rW,
                height: 1.6,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final Color backgroundColor;
  final VoidCallback onTap;
  final String tooltip;

  const _ActionButton({
    required this.icon,
    required this.color,
    required this.backgroundColor,
    required this.onTap,
    required this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14.rW),
          child: Container(
            padding: EdgeInsets.all(10.rW),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(14.rW),
            ),
            child: Icon(icon, size: 20.rW, color: color),
          ),
        ),
      ),
    );
  }
}

//////////////
///
