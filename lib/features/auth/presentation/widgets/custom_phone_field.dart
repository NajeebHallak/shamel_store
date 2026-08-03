// import 'dart:async';

// import 'package:al_attrash/core/utils/app_text_style.dart';
// import 'package:flutter/material.dart';
// import 'package:intl_phone_field/intl_phone_field.dart';
// import 'package:intl_phone_field/phone_number.dart';

// class CustomPhoneField extends StatelessWidget {
//   final TextEditingController? controller;
//   final ValueChanged<PhoneNumber> onChanged;
//   final FutureOr<String?> Function(PhoneNumber?) validator;

//   const CustomPhoneField({
//     super.key,
//     this.controller,
//     required this.onChanged,
//     required this.validator,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final colorScheme = Theme.of(context).colorScheme;

//     return IntlPhoneField(
//       controller: controller,

//       // 🇸🇾 الدولة الافتراضية
//       initialCountryCode: 'SY',

//       // نص البحث في القائمة
//       searchText: 'Search for the country',

//       // إظهار سهم القائمة المنسدلة في نهاية رمز الدولة
//       showDropdownIcon: true,
//       dropdownIconPosition: IconPosition.trailing,

//       decoration: InputDecoration(
//         labelText: 'Phone Number',
//         labelStyle: AppTextStyle.textStylelabel(context),
//         hintText: '9X XXX XXXX',

//         border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide(color: colorScheme.primary),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide(color: colorScheme.primary, width: 2),
//         ),
//         errorBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide(color: colorScheme.error),
//         ),
//       ),
//       validator: validator,
//       onChanged: (phone) {
//         onChanged(phone);

//         print('رمز الدولة: ${phone.countryCode}&\n');
//         print('الرقم المدخل: ${phone.number}&\n');
//         print('الرقم الكامل الدولي: ${phone.completeNumber}&\n');
//       },
//     );
//   }
// }
import 'dart:async';

import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:flutter/material.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:intl_phone_field/phone_number.dart';

class CustomPhoneField extends StatelessWidget {
  final TextEditingController? controller;
  final ValueChanged<PhoneNumber> onChanged;
  final FutureOr<String?> Function(PhoneNumber?) validator;

  const CustomPhoneField({
    super.key,
    this.controller,
    required this.onChanged,
    required this.validator,
  });

  @override
  Widget build(BuildContext context) {
    var l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    return IntlPhoneField(
      controller: controller,

      // 🇸🇾 الدولة الافتراضية
      initialCountryCode: 'SY',

      // 🛑 إلغاء التحقق التلقائي الصارم للطول من المكتبة
      // لكي يتقبل الـ 9 أرقام وتعتمد أنت على الـ Validator الخاص بك
      disableLengthCheck: false,

      // نص البحث في القائمة
      searchText: l10n.searchForTheCountry,

      // إظهار سهم القائمة المنسدلة في نهاية رمز الدولة
      showDropdownIcon: true,
      dropdownIconPosition: IconPosition.trailing,

      decoration: InputDecoration(
        labelText: l10n.phoneNumber,
        labelStyle: AppTextStyle.textStylelabel(context),
        hintText: '9X XXX XXXX', // الـ Hint الصحيح للـ 9 أرقام السورية

        border: OutlineInputBorder(borderRadius: Consts.kBorderRadius),
        enabledBorder: OutlineInputBorder(
          borderRadius: Consts.kBorderRadius,
          borderSide: BorderSide(color: colorScheme.primary),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: Consts.kBorderRadius,
          borderSide: BorderSide(color: colorScheme.primary, width: 2.rW),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: Consts.kBorderRadius,
          borderSide: BorderSide(color: colorScheme.error),
        ),
      ),
      validator: validator,
      onChanged: (phone) {
        onChanged(phone);

        print('رمز الدولة: ${phone.countryCode}');
        print('الرقم المدخل: ${phone.number}');
        print('الرقم الكامل الدولي: ${phone.completeNumber}');
      },
    );
  }
}
