import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/services/cache_helper.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/features/setting/presentation/widgets/update_account_alert_dialog.dart';
import 'package:flutter/material.dart';

class UpdateAccountSowDialog extends StatelessWidget {
  // 1️⃣ المتغيرات التي تحتاجها الويدجت لبناء الواجهة
  final ColorScheme colorScheme;
  final GlobalKey<FormState> formKey;
  final AppLocalizations l10n;
  final TextEditingController nameController;
  final TextEditingController emailController;

  // 2️⃣ الـ Constructor الخاص بالويدجت (عادي جداً)
  const UpdateAccountSowDialog({
    super.key,
    required this.colorScheme,
    required this.formKey,
    required this.l10n,
    required this.nameController,
    required this.emailController,
  });

  // 3️⃣ الدالة الإستاتيكية (طريقة مختصرة لتجهيز البيانات وإظهار الشاشة)
  static Future<void> show(BuildContext context, AppLocalizations l10n) {
    // أ) تجهيز الـ Controllers والبيانات أولاً
    final nameController = TextEditingController(
      text: CacheHelper.getData(key: Consts.kNameKye) ?? '',
    );
    final emailController = TextEditingController(
      text: CacheHelper.getData(key: Consts.kEmailKye) ?? '',
    );
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();

    // ب) إظهار الـ Dialog وإمراره للـ Widget الأساسية
    return showDialog(
      context: context,
      builder: (dialogContext) {
        return UpdateAccountSowDialog(
          colorScheme: Theme.of(dialogContext).colorScheme,
          formKey: formKey,
          l10n: l10n,
          nameController: nameController,
          emailController: emailController,
        );
      },
    );
  }

  // 4️⃣ بناء واجهة الـ Dialog الفعلية (UI)
  @override
  Widget build(BuildContext context) {
    return UpdateAccountAlertDialog(
      l10n: l10n,
      formKey: formKey,
      nameController: nameController,
      emailController: emailController,
      colorScheme: colorScheme,
    );
  }
}
