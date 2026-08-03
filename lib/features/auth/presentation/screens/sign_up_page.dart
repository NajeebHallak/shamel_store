import 'package:al_attrash/features/auth/presentation/widgets/custom_sign_up_body.dart';
import 'package:al_attrash/features/auth/presentation/widgets/my_app_bar.dart';
import 'package:flutter/material.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: MyAppBar(), body: CustomSignUpBody());
  }
}
