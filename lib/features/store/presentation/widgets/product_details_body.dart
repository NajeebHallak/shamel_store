import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/router/app_page_name.dart';
import 'package:al_attrash/core/services/cache_helper.dart';
import 'package:al_attrash/core/utils/confirm_delete_dialog.dart';
import 'package:al_attrash/features/store/data/model/prodyct_model/product_model.dart';
import 'package:al_attrash/features/store/presentation/cubit/productdetails/productdetails_cubit.dart';
import 'package:al_attrash/features/store/presentation/widgets/product_bottom_action_row.dart';
import 'package:al_attrash/features/store/presentation/widgets/product_image_slider.dart';
import 'package:al_attrash/features/store/presentation/widgets/product_info_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ProductDetailsBody extends StatefulWidget {
  final ProductModel product;

  const ProductDetailsBody({super.key, required this.product});

  @override
  State<ProductDetailsBody> createState() => _ProductDetailsBodyState();
}

class _ProductDetailsBodyState extends State<ProductDetailsBody> {
  int _quantity = 1;
  int _currentImageIndex = 0;

  void _onEditProduct() {
    GoRouter.of(
      context,
    ).pushReplacement(AppPageName.addEditProductPath, extra: widget.product);
  }

  void _onDeleteProduct() {
    ConfirmDeleteDialog.show(
      context,
      content:
          'هل أنت تأكد من أنك تريد حذف هذا المنتج؟ لا يمكن التراجع عن هذا الإجراء.',
      onConfirm: () {
        BlocProvider.of<ProductdetailsCubit>(
          context,
        ).deleteProduct(widget.product.productId);
      },
      title: 'حذف المنتج',
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<String> dummyImages = [
      widget.product.imageUrl,
      widget.product.imageUrl,
      widget.product.imageUrl,
    ];

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.zero,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ProductImageSlider(
                  images: dummyImages,
                  heroTag: widget.product.imageUrl,
                  currentIndex: _currentImageIndex,
                  onPageChanged: (index) {
                    setState(() {
                      _currentImageIndex = index;
                    });
                  },
                ),
                ProductInfoSection(product: widget.product),
              ],
            ),
          ),
        ),
        // 🌟 شريط التحكم الخاص بالأدمن فوق شريط الشراء بدون المساس بالصورة
        if (CacheHelper.isAdmin)
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.rW, vertical: 8.rH),
            decoration: BoxDecoration(
              color: Theme.of(
                context,
              ).colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
              border: Border(
                top: BorderSide(
                  color: Theme.of(
                    context,
                  ).colorScheme.outline.withValues(alpha: 0.1),
                ),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _onEditProduct,
                    icon: Icon(Icons.edit_outlined, size: 18.rW),
                    label: const Text('تعديل المنتج'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(
                        context,
                      ).colorScheme.primaryContainer,
                      foregroundColor: Theme.of(
                        context,
                      ).colorScheme.onPrimaryContainer,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.rW),
                      ),
                    ),
                  ),
                ),
                AppGap.w12,
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _onDeleteProduct,
                    icon: Icon(Icons.delete_outline_rounded, size: 18.rW),
                    label: const Text('حذف المنتج'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Theme.of(context).colorScheme.error,
                      side: BorderSide(
                        color: Theme.of(context).colorScheme.error,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.rW),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ProductBottomActionRow(
          product: widget.product,
          quantity: _quantity,
          onIncrement: () {
            setState(() {
              _quantity++;
            });
          },
          onDecrement: () {
            if (_quantity > 1) {
              setState(() {
                _quantity--;
              });
            }
          },
        ),
      ],
    );
  }
}
