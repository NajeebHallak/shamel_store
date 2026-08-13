import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/features/store/data/model/category_model/category_model.dart';
import 'package:al_attrash/features/store/presentation/cubit/feathred_product/feathred_product_cubit.dart';
import 'package:al_attrash/features/store/presentation/screens/store_category_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StoreCategoriesSection extends StatefulWidget {
  final List<CategoryModel> categoryModel;
  const StoreCategoriesSection({super.key, required this.categoryModel});

  @override
  State<StoreCategoriesSection> createState() => _StoreCategoriesSectionState();
}

class _StoreCategoriesSectionState extends State<StoreCategoriesSection> {
  int _selectedIndex = 0;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // ✅ طلب منتجات القسم الأول افتراضياً عند تحميل الـ Widget
    if (widget.categoryModel.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        BlocProvider.of<FeathredProductCubit>(
          context,
        ).getProduct(idCategody: widget.categoryModel[0].categoryId);
      });
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onCategorySelected(int index, BuildContext context) {
    if (_selectedIndex == index) return;

    setState(() {
      _selectedIndex = index;
    });

    BlocProvider.of<FeathredProductCubit>(
      context,
    ).getProduct(idCategody: widget.categoryModel[index].categoryId);

    final double itemTotalWidth = 84.rW + 16.rW;
    final double screenWidth = MediaQuery.of(context).size.width;
    double offset =
        (index * itemTotalWidth) - (screenWidth / 2) + (itemTotalWidth / 2);

    if (_scrollController.hasClients) {
      offset = offset.clamp(0.0, _scrollController.position.maxScrollExtent);
      _scrollController.animateTo(
        offset,
        duration: const Duration(milliseconds: 250),
        curve: Curves.fastOutSlowIn,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return SizedBox(
      height: 70.rH, // زيادة خفيفة لاستيعاب الحجم المتكبر للأزرار
      child: ListView.builder(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 16.rW),
        itemCount: widget.categoryModel.length,
        itemBuilder: (context, index) {
          return StoreCategoryItem(
            onTap: () => _onCategorySelected(index, context),
            isSelected: _selectedIndex == index,
            colorScheme: colorScheme,
            categoryName: widget.categoryModel[index].name!,
          );
        },
      ),
    );
  }
}
