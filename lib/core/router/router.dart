// GoRouter configuration
import 'package:al_attrash/core/router/app_page_name.dart';
import 'package:al_attrash/features/auth/presentation/screens/forget_password_page.dart';
import 'package:al_attrash/features/auth/presentation/screens/log_in_page.dart';
import 'package:al_attrash/features/auth/presentation/screens/sign_up_page.dart'
    show SignUpPage;
import 'package:al_attrash/features/auth/presentation/screens/verify_account_page.dart';
import 'package:al_attrash/features/auth/presentation/screens/verify_code_page.dart';
import 'package:al_attrash/features/main/presentation/screens/main_page.dart';
import 'package:al_attrash/features/setting/presentation/screens/account_page.dart';
import 'package:al_attrash/features/setting/presentation/screens/change_password_page.dart';
import 'package:go_router/go_router.dart';

final router = GoRouter(
  routes: [
    GoRoute(
      path: AppPageName.mainPage,
      builder: (context, state) => MainPage(),
    ),
    GoRoute(
      path: AppPageName.loInPage,
      builder: (context, state) => LogInPage(),
    ),
    GoRoute(
      path: AppPageName.signUpPage,
      builder: (context, state) => SignUpPage(),
    ),
    GoRoute(
      path: AppPageName.forgetPasswordPage,
      builder: (context, state) => ForgetPasswordPage(),
    ),
    GoRoute(
      path: AppPageName.verifyCodePage,
      builder: (context, state) => Verifycodepage(),
    ),
    GoRoute(
      path: AppPageName.verifyAccountPage,
      builder: (context, state) => VerifyAccountPage(),
    ),
    GoRoute(
      path: AppPageName.accountPage,
      builder: (context, state) => AccountPage(),
    ),
    GoRoute(
      path: AppPageName.changePasswordPage,
      builder: (context, state) => ChangePasswordPage(),
    ),
  ],
);
