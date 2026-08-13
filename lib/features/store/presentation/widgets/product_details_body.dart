import 'package:al_attrash/features/store/data/model/prodyct_model/product_model.dart';
import 'package:al_attrash/features/store/presentation/widgets/product_bottom_action_row.dart';
import 'package:al_attrash/features/store/presentation/widgets/product_image_slider.dart';
import 'package:al_attrash/features/store/presentation/widgets/product_info_section.dart';
import 'package:flutter/material.dart';

class ProductDetailsBody extends StatefulWidget {
  final ProductModel product;
  const ProductDetailsBody({super.key, required this.product});

  @override
  State<ProductDetailsBody> createState() => _ProductDetailsBodyState();
}

class _ProductDetailsBodyState extends State<ProductDetailsBody> {
  int _quantity = 1;
  int _currentImageIndex = 0;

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
            padding: EdgeInsets.zero, // 👈 منع أي مسافة بيضاء من الأعلى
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
