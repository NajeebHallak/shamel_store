// // GoRouter configuration
// import 'package:al_attrash/core/router/app_page_name.dart';
// import 'package:al_attrash/features/auth/presentation/screens/forget_password_page.dart';
// import 'package:al_attrash/features/auth/presentation/screens/log_in_page.dart';
// import 'package:al_attrash/features/auth/presentation/screens/sign_up_page.dart'
//     show SignUpPage;
// import 'package:al_attrash/features/auth/presentation/screens/verify_account_page.dart';
// import 'package:al_attrash/features/auth/presentation/screens/verify_code_page.dart';
// import 'package:al_attrash/features/main/presentation/screens/main_page.dart';
// import 'package:al_attrash/features/setting/presentation/screens/account_page.dart';
// import 'package:al_attrash/features/setting/presentation/screens/change_password_page.dart';
// import 'package:al_attrash/features/store/presentation/screens/product_details_page.dart';
// import 'package:al_attrash/features/store/presentation/screens/search_page.dart';
// import 'package:go_router/go_router.dart';

// final router = GoRouter(
//   routes: [
//     GoRoute(
//       path: AppPageName.mainPage,
//       builder: (context, state) => MainPage(),
//     ),
//     GoRoute(
//       path: AppPageName.loInPage,
//       builder: (context, state) => LogInPage(),
//     ),
//     GoRoute(
//       path: AppPageName.signUpPage,
//       builder: (context, state) => SignUpPage(),
//     ),
//     GoRoute(
//       path: AppPageName.forgetPasswordPage,
//       builder: (context, state) => ForgetPasswordPage(),
//     ),
//     GoRoute(
//       path: AppPageName.verifyCodePage,
//       builder: (context, state) => Verifycodepage(),
//     ),
//     GoRoute(
//       path: AppPageName.verifyAccountPage,
//       builder: (context, state) => VerifyAccountPage(),
//     ),
//     GoRoute(
//       path: AppPageName.accountPage,
//       builder: (context, state) => AccountPage(),
//     ),
//     GoRoute(
//       path: AppPageName.changePasswordPage,
//       builder: (context, state) => ChangePasswordPage(),
//     ),
//     GoRoute(
//       path: AppPageName.searchPage,
//       builder: (context, state) => SearchPage(),
//     ),
//     GoRoute(
//       path: AppPageName.productDetailsPage,
//       builder: (context, state) {
//         final product = state.extra as Map<String, String>? ?? {};
//         return ProductDetailsPage(product: product);
//       },
//     ),
//   ],
// );
import 'package:al_attrash/core/router/app_page_name.dart';
import 'package:al_attrash/core/services/cache_helper.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/utils/server_locator_get_it.dart';
import 'package:al_attrash/features/auth/presentation/screens/forget_password_page.dart';
import 'package:al_attrash/features/auth/presentation/screens/log_in_page.dart';
import 'package:al_attrash/features/auth/presentation/screens/sign_up_page.dart'
    show SignUpPage;
import 'package:al_attrash/features/auth/presentation/screens/verify_account_page.dart';
import 'package:al_attrash/features/auth/presentation/screens/verify_code_page.dart';
import 'package:al_attrash/features/main/presentation/screens/main_page.dart';
import 'package:al_attrash/features/setting/presentation/screens/account_page.dart';
import 'package:al_attrash/features/setting/presentation/screens/change_password_page.dart';
import 'package:al_attrash/features/store/data/repository/store_repo_impl.dart/store_repo_impl.dart';
import 'package:al_attrash/features/store/presentation/cubit/productdetails/productdetails_cubit.dart';
import 'package:al_attrash/features/store/presentation/cubit/searchproduct/searchproduct_cubit.dart';
import 'package:al_attrash/features/store/presentation/screens/product_details_page.dart';
import 'package:al_attrash/features/store/presentation/screens/search_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

// دالة وهمية لفحص التوكن (استبدلها بالدالة الخاصة بك من FlutterSecureStorage أو SharedPrefs)
Future<bool> hasToken() async {
  /// الخيار الثاني: إذا كنت تستخدم CacheHelper المعرف في مشروعك
  final String? token = await CacheHelper.getData(key: Consts.kTheToken);

  return token != null && token.isNotEmpty;
}

final router = GoRouter(
  initialLocation: AppPageName.mainPage,

  // 🌟 الصيغة الرسمية للتوجيه المباشر (Auth Guard)
  redirect: (BuildContext context, GoRouterState state) async {
    final bool isLoggedIn = await hasToken();

    // المسارات الخاصة بالمصادقة (التي لا تتطلب توكن)
    final isLoggingIn =
        state.matchedLocation == AppPageName.logInPage ||
        state.matchedLocation == AppPageName.signUpPage ||
        state.matchedLocation == AppPageName.forgetPasswordPage ||
        state.matchedLocation == AppPageName.verifyCodePage ||
        state.matchedLocation == AppPageName.verifyAccountPage;

    // 1. إذا لم يكن لديه توكن وحاول الدخول لصفحة محمية -> توجه لصفحة تسجيل الدخول
    if (!isLoggedIn && !isLoggingIn) {
      return AppPageName.logInPage;
    }

    // 2. إذا كان لديه توكن وحاول فتح صفحة تسجيل الدخول -> توجه للصفحة الرئيسية مباشرة
    if (isLoggedIn && isLoggingIn) {
      return AppPageName.mainPage;
    }

    // 3. إرجاع null تعني عدم التوجيه والبقاء في المسار الحالي
    return null;
  },

  routes: [
    GoRoute(
      path: AppPageName.mainPage,
      builder: (context, state) => const MainPage(),
    ),
    GoRoute(
      path: AppPageName.logInPage,
      builder: (context, state) => const LogInPage(),
    ),
    GoRoute(
      path: AppPageName.signUpPage,
      builder: (context, state) => const SignUpPage(),
    ),
    GoRoute(
      path: AppPageName.forgetPasswordPage,
      builder: (context, state) => const ForgetPasswordPage(),
    ),
    GoRoute(
      path: AppPageName.verifyCodePage,
      builder: (context, state) => const Verifycodepage(),
    ),
    GoRoute(
      path: AppPageName.verifyAccountPage,
      builder: (context, state) => const VerifyAccountPage(),
    ),
    GoRoute(
      path: AppPageName.accountPage,
      builder: (context, state) => const AccountPage(),
    ),
    GoRoute(
      path: AppPageName.changePasswordPage,
      builder: (context, state) => const ChangePasswordPage(),
    ),
    //////////////
    GoRoute(
      path: AppPageName.searchPage,
      builder: (context, state) => BlocProvider(
        create: (context) => SearchproductCubit(getIt<StoreRepoImpl>()),
        child: SearchPage(),
      ),
    ),

    GoRoute(
      path: AppPageName.productDetailsPage,
      builder: (context, state) {
        // استلام الـ ProductModel أو الـ ProductID الممرر كـ extra
        final productId = state.extra as int;

        return BlocProvider(
          create: (context) =>
              ProductdetailsCubit(getIt<StoreRepoImpl>())
                ..fetchProductDetails(productId: productId),
          child: ProductDetailsPage(),
        );
      },
    ),
  ],
);
