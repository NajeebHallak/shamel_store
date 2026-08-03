import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/localization/localization_cubit/localization_cubit.dart';
import 'package:al_attrash/core/localization/localization_cubit/localization_state.dart';
import 'package:al_attrash/core/router/router.dart';
import 'package:al_attrash/core/services/cache_helper.dart';
import 'package:al_attrash/core/theme/app_theme.dart';
import 'package:al_attrash/features/setting/presentation/cubit/theme_cubit/theme_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // تهيئة الأبعاد الأولية قبل بناء الـ MaterialApp لتفادي خطأ LateInitializationError في الـ Theme
  AppResponsive.initWithoutContext();

  // تهيئة كلاس التخزين
  await CacheHelper.init();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<LocalizationCubit>(
          create: (context) => LocalizationCubit(),
        ),
        BlocProvider<ThemeCubit>(create: (context) => ThemeCubit()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, state) {
        bool isLight = BlocProvider.of<ThemeCubit>(context).isLight;
        return BlocBuilder<LocalizationCubit, LocalizationState>(
          builder: (context, state) {
            return MaterialApp.router(
              routerConfig: router,
              locale: state.locale,
              debugShowCheckedModeBanner: false,
              title: 'Flutter Demo',

              // الثيم الليلي
              darkTheme: AppTheme.darkTheme,
              // الثيم النهاري
              theme: AppTheme.lightTheme,

              // للتحكم بالنمط (System / Light / Dark)
              themeMode: isLight ? ThemeMode.light : ThemeMode.dark,
              // 👉 أضف هذا الجزء هنا:
              builder: (context, child) {
                // تهيئة الأبعاد بناءً على حجم الشاشة
                AppResponsive.init(context);
                return child!; // إرجاع التطبيق كما هو بعد التهيئة
              },

              // حزم الترجمة الخاصة بـ Flutter
              localizationsDelegates: const [
                AppLocalizations.delegate, // الملف المولد الخاص بك
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              supportedLocales: AppLocalizations.supportedLocales,
            );
          },
        );
      },
    );
  }
}
