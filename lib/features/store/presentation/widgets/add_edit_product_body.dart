import 'dart:io';

import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/features/store/data/model/prodyct_model/product_model.dart';
import 'package:al_attrash/features/store/data/model/request_model/product_request_model.dart';
import 'package:al_attrash/features/store/presentation/cubit/category_cuibit/featured_category_cubit.dart';
import 'package:al_attrash/features/store/presentation/cubit/manage_product/manage_product_cubit.dart';
import 'package:al_attrash/features/store/presentation/widgets/add_edit_category_submit_button.dart';
import 'package:al_attrash/features/store/presentation/widgets/category_dropdown_form_field_bloc_builder.dart';
import 'package:al_attrash/features/store/presentation/widgets/custom_product_text_field.dart';
import 'package:al_attrash/features/store/presentation/widgets/image_picker_form_field_product.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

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
    return Form(
      key: _formKey,

      child: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        padding: Consts.kPadding,

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,

          children: [
            CustomProductTextField(
              controller: _nameController,

              label: 'اسم المنتج',

              icon: Icons.shopping_bag_outlined,

              validator: (v) => v == null || v.trim().isEmpty
                  ? 'يرجى إدخال اسم المنتج'
                  : null,
            ),

            AppGap.h16,
            CategoryDropdownFormFieldBlocBuilder(
              selectedCategoryId: _selectedCategoryId,
              isLoading: widget.isLoading,
              onChanged: (value) {
                setState(() {
                  _selectedCategoryId = value;
                });
              },
            ),
            AppGap.h16,

            Row(
              children: [
                Expanded(
                  child: CustomProductTextField(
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
                  child: CustomProductTextField(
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

            ProductImagePickerFormField(
              selectedImageFile: _selectedImageFile,
              imageUrl: _imageUrlController.text,
              isLoading: widget.isLoading,
              onTap: _pickImage,
            ),

            AppGap.h16,

            CustomProductTextField(
              controller: _descriptionController,

              label: 'الوصف',

              icon: Icons.description_outlined,

              maxLines: 3,

              validator: (v) => v == null || v.trim().isEmpty
                  ? 'يرجى إدخال وصف المنتج'
                  : null,
            ),

            AppGap.h32,
            AddEditSubmitButton(
              isLoading: widget.isLoading,
              onPressed: _submitForm,
              data: isEditing ? 'حفظ التعديلات' : 'إضافة المنتج',
              icon: isEditing
                  ? Icons.check_circle_rounded
                  : Icons.add_circle_rounded,
            ),
          ],
        ),
      ),
    );
  }
}
