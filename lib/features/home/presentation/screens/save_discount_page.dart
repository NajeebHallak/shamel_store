import 'package:al_attrash/features/home/data/model/discount_model.dart';
import 'package:al_attrash/features/home/data/model/discount_request_model.dart';
import 'package:al_attrash/features/home/presentation/cubit/managediscounts/managediscounts_cubit.dart';
import 'package:al_attrash/features/home/presentation/widgets/Discount_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SaveDiscountPage extends StatefulWidget {
  final DiscountModel? discountModel;

  const SaveDiscountPage({super.key, this.discountModel});

  @override
  State<SaveDiscountPage> createState() => _SaveDiscountPageState();
}

class _SaveDiscountPageState extends State<SaveDiscountPage> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _codeController;
  late final TextEditingController _valueController;
  late final TextEditingController _maxUsesController;

  int _discountType = 0;
  bool _isActive = true;
  DateTime? _validFrom;
  DateTime? _validTo;
  bool _showDateError = false;

  bool get isEditMode => widget.discountModel != null;

  @override
  void initState() {
    super.initState();
    _codeController = TextEditingController(
      text: widget.discountModel?.code ?? '',
    );
    _valueController = TextEditingController(
      text: widget.discountModel?.discountValue.toString() ?? '',
    );
    _maxUsesController = TextEditingController(
      text: widget.discountModel?.maxUses.toString() ?? '',
    );

    if (isEditMode) {
      _discountType = widget.discountModel!.discountType;
      _isActive = widget.discountModel!.isActive;
      _validFrom = widget.discountModel!.validFrom;
      _validTo = widget.discountModel!.validTo;
    }
  }

  @override
  void dispose() {
    _codeController.dispose();
    _valueController.dispose();
    _maxUsesController.dispose();
    super.dispose();
  }

  Future<void> _pickDate({required bool isFromDate}) async {
    final now = DateTime.now();
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: isFromDate
          ? (_validFrom ?? now)
          : (_validTo ?? _validFrom ?? now),
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
    );

    if (pickedDate != null) {
      setState(() {
        if (isFromDate) {
          _validFrom = pickedDate;
        } else {
          _validTo = pickedDate;
        }
        if (_validFrom != null && _validTo != null) {
          _showDateError = false;
        }
      });
    }
  }

  void _submitForm(BuildContext context) {
    final isFormValid = _formKey.currentState!.validate();
    final areDatesValid = _validFrom != null && _validTo != null;

    if (!areDatesValid) {
      setState(() => _showDateError = true);
    }

    if (isFormValid && areDatesValid) {
      final preparedDiscountModel = DiscountRequestModel(
        discountId: widget.discountModel?.discountId ?? 0,
        code: _codeController.text.trim(),
        discountType: _discountType,
        discountValue: double.parse(_valueController.text.trim()),
        maxUses: int.parse(_maxUsesController.text.trim()),
        usedCount: isEditMode ? (widget.discountModel?.usedCount ?? 0) : 0,
        validFrom: _validFrom!,
        validTo: _validTo!,
        isActive: _isActive,
      );

      final cubit = BlocProvider.of<ManageDiscountsCubit>(context);
      if (isEditMode) {
        cubit.updateDiscount(
          widget.discountModel?.discountId ?? 0,
          preparedDiscountModel,
        );
      } else {
        cubit.addDiscount(preparedDiscountModel);
      }
      GoRouter.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          isEditMode ? 'تعديل كود الخصم' : 'إنشاء خصم جديد 🏷️',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DiscountTextFieldWidget(
                controller: _codeController,
                labelText: 'رمز الخصم (Promo Code)',
                hintText: 'مثال: COFFEE2026',
                prefixIcon: Icons.confirmation_number_outlined,
                validator: (val) {
                  if (val == null || val.trim().isEmpty)
                    return 'يرجى إدخال رمز الخصم';
                  return null;
                },
              ),
              const SizedBox(height: 18.0),

              DiscountTypeSelectorWidget(
                selectedType: _discountType,
                onChanged: (val) => setState(() => _discountType = val),
              ),
              const SizedBox(height: 18.0),

              DiscountTextFieldWidget(
                controller: _valueController,
                labelText: _discountType == 0
                    ? 'نسبة الخصم (%)'
                    : 'المبلغ المخصوم (\$)',
                hintText: _discountType == 0 ? 'مثال: 20' : 'مثال: 5000',
                prefixIcon: Icons.money_off_rounded,
                keyboardType: TextInputType.number,
                validator: (val) {
                  if (val == null || val.trim().isEmpty)
                    return 'يرجى إدخال قيمة الخصم';
                  if (double.tryParse(val) == null)
                    return 'يرجى إدخال رقم صحيح';
                  return null;
                },
              ),
              const SizedBox(height: 18.0),

              DiscountTextFieldWidget(
                controller: _maxUsesController,
                labelText: 'الحد الأقصى لمرات الاستخدام',
                hintText: 'مثال: 100',
                prefixIcon: Icons.people_outline_rounded,
                keyboardType: TextInputType.number,
                validator: (val) {
                  if (val == null || val.trim().isEmpty)
                    return 'يرجى إدخال الحد الأقصى للاستخدام';
                  if (int.tryParse(val) == null) return 'يرجى إدخال عدد صحيح';
                  return null;
                },
              ),
              const SizedBox(height: 18.0),

              DiscountDateRangePickerWidget(
                validFrom: _validFrom,
                validTo: _validTo,
                hasError: _showDateError,
                onSelectFromDate: () => _pickDate(isFromDate: true),
                onSelectToDate: () => _pickDate(isFromDate: false),
              ),
              const SizedBox(height: 20.0),

              DiscountActiveSwitchWidget(
                isActive: _isActive,
                onChanged: (val) => setState(() => _isActive = val),
              ),
              const SizedBox(height: 32.0),

              BlocBuilder<ManageDiscountsCubit, ManageDiscountsState>(
                builder: (context, state) {
                  bool isLoading = state is ManageDiscountsLoading;
                  return isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : SaveDiscountSubmitButtonWidget(
                          isEditMode: isEditMode,
                          onPressed: () => _submitForm(context),
                        );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
