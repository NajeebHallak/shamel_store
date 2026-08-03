import 'package:al_attrash/core/wigets/custom_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';

class ShowAndHidePassword extends StatelessWidget {
  final String text;
  final void Function() onPressed;
  const ShowAndHidePassword({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        SizedBox(
          width: AppResponsive.w(41),
          height: 45.rH,
          child: CustomElevatedButton(
            text: text,
            onPressed: onPressed,
            color: Theme.of(context).colorScheme.onPrimaryFixedVariant,
          ),
        ),
      ],
    );
  }
}
