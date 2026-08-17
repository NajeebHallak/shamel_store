import 'dart:io';

import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/toast_helper.dart';
import 'package:al_attrash/features/store/data/model/category_model/category_model.dart';
import 'package:al_attrash/features/store/data/model/prodyct_model/product_model.dart';
import 'package:al_attrash/features/store/data/model/request_model/product_request_model.dart';
import 'package:al_attrash/features/store/presentation/cubit/category_cuibit/featured_category_cubit.dart';
import 'package:al_attrash/features/store/presentation/cubit/manage_product/manage_product_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

class AddEditProductPage extends StatefulWidget {
  final ProductModel? productModel;

  const AddEditProductPage({super.key, this.productModel});

  @override
  State<AddEditProductPage> createState() => _AddEditProductPageState();
}

class _AddEditProductPageState extends State<AddEditProductPage> {
  bool get isEditing => widget.productModel != null;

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
          isEditing ? 'تعديل بيانات المنتج' : 'إضافة منتج جديد',

          style: AppTextStyle.textStyleTitleBold(
            context,
          ).copyWith(fontSize: 18.rW, fontWeight: FontWeight.bold),
        ),
      ),

      body: BlocConsumer<ManageProductCubit, ManageProductState>(
        listener: (context, state) {
          if (state is AddProductSuccess || state is UpdateProductSuccess) {
            ToastHelper.showSuccess(
              context,

              message: isEditing
                  ? 'تم تحديث بيانات المنتج بنجاح'
                  : 'تمت إضافة المنتج الجديد بنجاح',

              l10n: AppLocalizations.of(context)!,
            );

            BlocProvider.of<FeaturedCategoryCuibit>(context).getCategory();

            context.pop(true);
          } else if (state is ManageProductFailure) {
            ToastHelper.showError(
              context,

              message: state.errorMessage,

              l10n: AppLocalizations.of(context)!,
            );
          }
        },

        builder: (context, state) {
          final isLoading = state is ManageProductLoading;

          return AddEditProductBody(
            productModel: widget.productModel,

            isLoading: isLoading,
          );
        },
      ),
    );
  }
}

////////////////////////////////////////////////////

///

class AddEditProductBody extends StatefulWidget {
  final ProductModel? productModel;

  final bool isLoading;

  const AddEditProductBody({
    super.key,

    this.productModel,

    required this.isLoading,
  });

  @override
  State<AddEditProductBody> createState() => _AddEditProductBodyState();
}

class _AddEditProductBodyState extends State<AddEditProductBody> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _nameController;

  late TextEditingController _imageUrlController;

  late TextEditingController _priceController;

  late TextEditingController _stockController;

  late TextEditingController _descriptionController;

  File? _selectedImageFile;

  final ImagePicker _picker = ImagePicker();

  int? _selectedCategoryId;

  bool get isEditing => widget.productModel != null;

  @override
  void initState() {
    super.initState();

    BlocProvider.of<FeaturedCategoryCuibit>(context).getCategory();

    final p = widget.productModel;

    _nameController = TextEditingController(text: p?.name ?? '');

    _imageUrlController = TextEditingController(text: p?.imageUrl ?? '');

    _priceController = TextEditingController(
      text: p != null ? p.price.toString() : '',
    );

    _stockController = TextEditingController(
      text: p != null ? p.stockQuantity.toString() : '',
    );

    _descriptionController = TextEditingController(text: p?.description ?? '');

    _selectedCategoryId = p?.categoryId != 0 ? p?.categoryId : null;
  }

  @override
  void dispose() {
    _nameController.dispose();

    _imageUrlController.dispose();

    _priceController.dispose();

    _stockController.dispose();

    _descriptionController.dispose();

    super.dispose();
  }

  Future<void> _pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.gallery,

      imageQuality: 85,
    );

    if (pickedFile != null) {
      setState(() {
        _selectedImageFile = File(pickedFile.path);

        // نضع مسار الملف المحلي مؤقتاً بالـ Controller لنجاح الـ Validation

        _imageUrlController.text = pickedFile.path;
      });
    }
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final request = ProductRequestModel(
        productId: widget.productModel?.productId,

        name: _nameController.text.trim(),

        imageUrl: _imageUrlController.text.trim(),

        price: double.parse(_priceController.text.trim()),

        stockQuantity: int.parse(_stockController.text.trim()),

        description: _descriptionController.text.trim(),

        categoryId: _selectedCategoryId!,

        seasonType: 0,
      );

      final cubit = BlocProvider.of<ManageProductCubit>(context);

      if (isEditing) {
        cubit.updateProduct(
          widget.productModel!.productId,

          request,

          _selectedImageFile,
        );
      } else {
        cubit.addProduct(request, _selectedImageFile);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Form(
      key: _formKey,

      child: SingleChildScrollView(
        padding: EdgeInsets.all(16.rW),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,

          children: [
            _buildTextField(
              controller: _nameController,

              label: 'اسم المنتج',

              icon: Icons.shopping_bag_outlined,

              validator: (v) => v == null || v.trim().isEmpty
                  ? 'يرجى إدخال اسم المنتج'
                  : null,
            ),

            AppGap.h16,

            BlocBuilder<FeaturedCategoryCuibit, FeaturedCategoryState>(
              builder: (context, state) {
                List<CategoryModel> categories = [];

                bool isCategoryLoading = state is CategoryCuibitLoding;

                if (state is CategoryCuibitSuccess) {
                  categories = state.categoryModel;
                } else {
                  categories = context.read<FeaturedCategoryCuibit>().category;
                }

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
                      initialValue: _selectedCategoryId,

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

                      onChanged: widget.isLoading || isCategoryLoading
                          ? null
                          : (val) => setState(() => _selectedCategoryId = val),

                      validator: (val) =>
                          val == null ? 'يرجى اختيار القسم' : null,

                      decoration: InputDecoration(
                        hintText: isCategoryLoading
                            ? 'جاري تحميل الأقسام...'
                            : 'اختر القسم',

                        prefixIcon: Icon(
                          Icons.category_outlined,

                          color: colorScheme.primary,
                        ),

                        filled: true,

                        fillColor: colorScheme.surfaceContainerHighest
                            .withValues(alpha: 0.25),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16.rW),

                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),

            AppGap.h16,

            Row(
              children: [
                Expanded(
                  child: _buildTextField(
                    controller: _priceController,

                    label: 'السعر',

                    icon: Icons.payments_outlined,

                    keyboardType: TextInputType.number,

                    validator: (v) {
                      if (v == null || v.isEmpty) return 'أدخل السعر';

                      if (double.tryParse(v) == null) return 'سعر غير صالح';

                      return null;
                    },
                  ),
                ),

                AppGap.w12,

                Expanded(
                  child: _buildTextField(
                    controller: _stockController,

                    label: 'الكمية المتاحة',

                    icon: Icons.inventory_2_outlined,

                    keyboardType: TextInputType.number,

                    validator: (v) {
                      if (v == null || v.isEmpty) return 'أدخل الكمية';

                      if (int.tryParse(v) == null) return 'رقم غير صالح';

                      return null;
                    },
                  ),
                ),
              ],
            ),

            AppGap.h16,

            _buildImagePickerField(colorScheme),

            AppGap.h16,

            _buildTextField(
              controller: _descriptionController,

              label: 'الوصف',

              icon: Icons.description_outlined,

              maxLines: 3,

              validator: (v) => v == null || v.trim().isEmpty
                  ? 'يرجى إدخال وصف المنتج'
                  : null,
            ),

            AppGap.h32,

            ElevatedButton(
              onPressed: widget.isLoading ? null : _submitForm,

              style: ElevatedButton.styleFrom(
                backgroundColor: colorScheme.primary,

                foregroundColor: colorScheme.onPrimary,

                padding: EdgeInsets.symmetric(vertical: 16.rH),

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.rW),
                ),
              ),

              child: widget.isLoading
                  ? CircularProgressIndicator(color: colorScheme.onPrimary)
                  : Text(
                      isEditing ? 'حفظ التعديلات' : 'إضافة المنتج',

                      style: AppTextStyle.textStyleTitleBold(
                        context,
                      ).copyWith(fontSize: 16.rW, color: colorScheme.onPrimary),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImagePickerField(ColorScheme colorScheme) {
    final bool hasImage =
        _selectedImageFile != null ||
        (_imageUrlController.text.isNotEmpty &&
            !_imageUrlController.text.contains('/'));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Text(
          'صورة المنتج',

          style: AppTextStyle.textStyleTitleBold(
            context,
          ).copyWith(fontSize: 14.rW),
        ),

        AppGap.h8,

        FormField<String>(
          validator: (_) => _imageUrlController.text.trim().isEmpty
              ? 'يرجى اختيار صورة للمنتج'
              : null,

          builder: (formState) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                GestureDetector(
                  onTap: widget.isLoading ? null : _pickImage,

                  child: Container(
                    height: 140.rH,

                    width: double.infinity,

                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerHighest.withValues(
                        alpha: 0.25,
                      ),

                      borderRadius: BorderRadius.circular(16.rW),

                      border: Border.all(
                        color: formState.hasError
                            ? colorScheme.error
                            : colorScheme.outline.withValues(alpha: 0.2),
                      ),
                    ),

                    child: _selectedImageFile != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(16.rW),

                            child: Image.file(
                              _selectedImageFile!,

                              fit: BoxFit.cover,
                            ),
                          )
                        : _imageUrlController.text.startsWith('http')
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(16.rW),

                            child: Image.network(
                              _imageUrlController.text,

                              fit: BoxFit.cover,

                              errorBuilder: (_, __, ___) =>
                                  _buildPlaceholderImage(colorScheme),
                            ),
                          )
                        : _buildPlaceholderImage(colorScheme),
                  ),
                ),

                if (formState.hasError) ...[
                  AppGap.h8,

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12.rW),

                    child: Text(
                      formState.errorText!,

                      style: TextStyle(
                        color: colorScheme.error,

                        fontSize: 12.rW,
                      ),
                    ),
                  ),
                ],
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildPlaceholderImage(ColorScheme colorScheme) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,

      children: [
        Icon(
          Icons.add_a_photo_outlined,

          size: 36.rW,

          color: colorScheme.primary,
        ),

        AppGap.h8,

        Text(
          'اضغط لاختيار صورة من المعرض',

          style: AppTextStyle.textStyleTitleBold(
            context,
          ).copyWith(fontSize: 13.rW, color: colorScheme.outline),
        ),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,

    required String label,

    required IconData icon,

    TextInputType keyboardType = TextInputType.text,

    int maxLines = 1,

    String? Function(String?)? validator,
  }) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Text(
          label,

          style: AppTextStyle.textStyleTitleBold(
            context,
          ).copyWith(fontSize: 14.rW),
        ),

        AppGap.h8,

        TextFormField(
          controller: controller,

          keyboardType: keyboardType,

          maxLines: maxLines,

          validator: validator,

          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: colorScheme.primary),

            filled: true,

            fillColor: colorScheme.surfaceContainerHighest.withValues(
              alpha: 0.25,
            ),

            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.rW),

              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }
}
