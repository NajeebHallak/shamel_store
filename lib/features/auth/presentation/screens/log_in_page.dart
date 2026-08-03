import 'package:al_attrash/features/auth/presentation/widgets/custom_log_in_body.dart';
import 'package:al_attrash/features/auth/presentation/widgets/my_app_bar.dart';
import 'package:flutter/material.dart';

class LogInPage extends StatelessWidget {
  const LogInPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: MyAppBar(), body: CustomLogInBody());
  }
}
