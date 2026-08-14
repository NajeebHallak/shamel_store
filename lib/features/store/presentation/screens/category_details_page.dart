import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/wigets/custom_app_loadingIndicator.dart';
import 'package:al_attrash/core/wigets/custom_error_widget.dart';
import 'package:al_attrash/features/store/data/model/category_model/category_model.dart';
import 'package:al_attrash/features/store/data/model/prodyct_model/product_model.dart';
import 'package:al_attrash/features/store/presentation/cubit/categorydetails/categorydetails_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CategoryDetailsPage extends StatelessWidget {
  const CategoryDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text('تفاصيل القسم'),
        centerTitle: true,
        elevation: 0,
      ),
      body: BlocBuilder<CategoryDetailsCubit, CategoryDetailsState>(
        builder: (context, state) {
          if (state is CategoryDetailsLoading) {
            return CustomAppLoadingIndicator();
          } else if (state is CategoryDetailsFailure) {
            return CustomErrorWidget(
              errorMessage: state.errorMessage,
              onPressed: () {},
            );
          } else if (state is CategoryDetailsSuccess) {
            final category = state.categoryModel;
            final products = category.products ?? [];

            return CategoryDetailsBody(
              colorScheme: colorScheme,
              category: category,
              theme: theme,
              products: products,
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}

class CategoryDetailsBody extends StatelessWidget {
  const CategoryDetailsBody({
    super.key,
    required this.colorScheme,
    required this.category,
    required this.theme,
    required this.products,
  });

  final ColorScheme colorScheme;
  final CategoryModel category;
  final ThemeData theme;
  final List<ProductModel> products;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        // Header Info Section
        SliverToBoxAdapter(
          child: Container(
            margin: EdgeInsets.all(16.rW),
            padding: EdgeInsets.all(20.rW),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  colorScheme.primaryContainer.withValues(alpha: 0.8),
                  colorScheme.surface,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20.rW),
              boxShadow: [
                BoxShadow(
                  color: colorScheme.shadow.withValues(alpha: 0.08),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        category.name ?? '',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: colorScheme.onSurface,
                        ),
                      ),
                    ),
                    // Badge لعدد المنتجات
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.rW,
                        vertical: 6.rH,
                      ),
                      decoration: BoxDecoration(
                        color: colorScheme.primary,
                        borderRadius: BorderRadius.circular(12.rW),
                      ),
                      child: Text(
                        '${products.length} منتج',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: colorScheme.onPrimary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                if (category.description != null &&
                    category.description!.isNotEmpty) ...[
                  SizedBox(height: 12.rH),
                  Text(
                    category.description!,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      height: 1.5,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),

        // Products Section Header
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.rW, vertical: 8.rH),
            child: Text(
              'منتجات القسم',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),

        // Products Grid / Empty State
        if (products.isEmpty)
          SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.inventory_2_outlined,
                    size: 64.rW,
                    color: colorScheme.outline,
                  ),
                  SizedBox(height: 12.rH),
                  Text(
                    'لا يوجد منتجات متاحة في هذا القسم حالياً',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: colorScheme.outline,
                    ),
                  ),
                ],
              ),
            ),
          )
        else
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 16.rW, vertical: 8.rH),
            sliver: SliverGrid(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12.rH,
                crossAxisSpacing: 12.rW,
                childAspectRatio: 0.72,
              ),
              delegate: SliverChildBuilderDelegate((context, index) {
                final product = products[index];
                return _CategoryProductCard(
                  product: product,
                  colorScheme: colorScheme,
                  theme: theme,
                );
              }, childCount: products.length),
            ),
          ),
      ],
    );
  }
}

/// بطاقة عرض المنتج المصغرة داخل شبكة المنتجات
class _CategoryProductCard extends StatelessWidget {
  final ProductModel product;
  final ColorScheme colorScheme;
  final ThemeData theme;

  const _CategoryProductCard({
    required this.product,
    required this.colorScheme,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.rW)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // صورة المنتج
          Expanded(
            child: Stack(
              children: [
                Positioned.fill(
                  child: product.imageUrl.isNotEmpty
                      ? Image.network(
                          product.imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            color: colorScheme.surfaceContainerHighest,
                            child: Icon(
                              Icons.broken_image,
                              color: colorScheme.outline,
                            ),
                          ),
                        )
                      : Container(
                          color: colorScheme.surfaceContainerHighest,
                          child: Icon(Icons.image, color: colorScheme.outline),
                        ),
                ),
              ],
            ),
          ),
          // تفاصيل المنتج
          Padding(
            padding: EdgeInsets.all(10.rW),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name ?? 'منتج بدون اسم',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4.rH),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${product.price ?? 0} ل.س',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 14.rW,
                      color: colorScheme.outline,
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
}
