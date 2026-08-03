// import 'package:flutter/material.dart';

// class AppTheme {
//   // ---------------------------------------------------------------------------
//   // ☀️ LIGHT THEME (الثيم النهاري)
//   // ---------------------------------------------------------------------------
//   static ThemeData get lightTheme {
//     const seedYellow = Color(0xFFE6A100);

//     final colorScheme = ColorScheme.fromSeed(
//       seedColor: seedYellow,
//       brightness: Brightness.light,
//       primary: const Color(0xFFD99B00), // أصفر ذهبي غني
//       onPrimary: Colors.white, // نص أبيض فوق الأصفر الرئيسي
//       primaryContainer: const Color(0xFFFFF3D1),
//       onPrimaryContainer: const Color(0xFF523B00),
//       secondary: const Color(0xFFFF7F3E),
//       onSecondary: Colors.white,
//       surface: const Color(0xFFFCFBF7), // خلفية الـ Scaffold (أوف وايت)
//       onSurface: const Color(0xFF1F1B16),
//     );

//     return ThemeData(
//       useMaterial3: true,
//       colorScheme: colorScheme,

//       scaffoldBackgroundColor:
//           colorScheme.surface, // خلفية الصفحات فاتحة ودافئة
//       // 🌟 تم تمييز الـ AppBar هنا بلون ذهبي غني
//       appBarTheme: AppBarTheme(
//         backgroundColor:
//             colorScheme.primary, // 👈 لون الـ AppBar أصبح الأصفر الذهبي المميز
//         foregroundColor:
//             colorScheme.onPrimary, // 👈 لون النص والأيقونات أصبح أبيض للتباين
//         elevation: 3, // ظلال خفيفة لإبراز الـ AppBar عن خلفية الصفحة
//         shadowColor: colorScheme.primary.withValues(alpha: 0.3),
//         centerTitle: true,
//         scrolledUnderElevation: 4,
//         titleTextStyle: TextStyle(
//           color: colorScheme.onPrimary, // نص أبيض واضح فوق الخلفية الذهبية
//           fontSize: 20,
//           fontWeight: FontWeight.bold,
//         ),
//       ),

//       elevatedButtonTheme: ElevatedButtonThemeData(
//         style: ElevatedButton.styleFrom(
//           backgroundColor: colorScheme.primary,
//           foregroundColor: colorScheme.onPrimary,
//           elevation: 2,
//           padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16),
//           ),
//         ),
//       ),

//       cardTheme: CardThemeData(
//         color: Colors.white,
//         elevation: 1.5,
//         shadowColor: colorScheme.primary.withValues(alpha: 0.15),
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//       ),

//       inputDecorationTheme: InputDecorationTheme(
//         filled: true,
//         fillColor: colorScheme.primaryContainer.withValues(alpha: 0.3),
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(16),
//           borderSide: BorderSide.none,
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(16),
//           borderSide: BorderSide(color: colorScheme.primary, width: 2),
//         ),
//       ),
//     );
//   }

//   // ---------------------------------------------------------------------------
//   // 🌙 DARK THEME (الثيم الليلي)
//   // ---------------------------------------------------------------------------
//   static ThemeData get darkTheme {
//     const seedYellowDark = Color(0xFFFFC107);

//     final colorScheme = ColorScheme.fromSeed(
//       seedColor: seedYellowDark,
//       brightness: Brightness.dark,
//       // أصفر برونزي هادئ ومطفأ لراحة العين بدلاً من النيون الساطع
//       primary: const Color(0xFFE5B869),
//       // نص داكن دافئ فوق الأصفر
//       onPrimary: const Color(0xFF241A08),
//       // حاوية داكنة بلمسة كاكاو/خشبية ناعمة
//       primaryContainer: const Color(0xFF2D2419),
//       // نص ذهبي ناعم غير حاد
//       onPrimaryContainer: const Color(0xFFF3DFBB),
//       secondary: const Color(0xFFE0A98B),
//       onSecondary: const Color(0xFF3B1E11),
//       // خلفية داكنة مخملية مريحة جداً للعين (Slate Charcoal) وليست سوداء حادة
//       surface: const Color(0xFF1B1917),
//       onSurface: const Color(0xFFE6E1DC),
//     );

//     return ThemeData(
//       useMaterial3: true,
//       colorScheme: colorScheme,

//       scaffoldBackgroundColor: colorScheme.surface, // خلفية داكنة مخملية مريحة
//       // 🌟 الـ AppBar الليلي بلون مدمج ناعم ينسجم مع الخلفية دون إزعاج بصري
//       appBarTheme: AppBarTheme(
//         backgroundColor: colorScheme.surface, // إبقاء الخلفية متناسقة وهادئة
//         foregroundColor: colorScheme.onSurface,
//         elevation: 0, // إلغاء الظل الحاد لمظهر عصري مسطح (Flat & Clean)
//         shadowColor: Colors.black.withValues(alpha: 0.2),
//         centerTitle: true,
//         scrolledUnderElevation: 2,
//         titleTextStyle: TextStyle(
//           color: colorScheme.onSurface, // نص مريح للعين
//           fontSize: 20,
//           fontWeight: FontWeight.bold,
//         ),
//       ),

//       elevatedButtonTheme: ElevatedButtonThemeData(
//         style: ElevatedButton.styleFrom(
//           backgroundColor: colorScheme.primary,
//           foregroundColor: colorScheme.onPrimary,
//           elevation: 2,
//           shadowColor: colorScheme.primary.withValues(alpha: 0.15),
//           padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16),
//           ),
//         ),
//       ),

//       cardTheme: CardThemeData(
//         // لون الكروت يرتفع بدرجة واحدة خفيفة عن الخلفية لإعطاء عمق فاخر (Elevated Surface)
//         color: const Color(0xFF25221F),
//         elevation: 2,
//         shadowColor: Colors.black.withValues(alpha: 0.3),
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//       ),

//       inputDecorationTheme: InputDecorationTheme(
//         filled: true,
//         // خلفية حقول النصوص أصبحت أكثر نعومة وتجانساً
//         fillColor: colorScheme.primaryContainer.withValues(alpha: 0.25),
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(16),
//           borderSide: BorderSide.none,
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(16),
//           borderSide: BorderSide(color: colorScheme.primary, width: 1.5),
//         ),
//       ),
//     );
//   }
// }

// ////////////////////////////////////////
import 'package:flutter/material.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';

class AppTheme {
  // ---------------------------------------------------------------------------
  // ☀️ LIGHT THEME (الثيم النهاري)
  // ---------------------------------------------------------------------------
  static ThemeData get lightTheme {
    // اللون الخام الأساسي لتوليد درجات الألوان المتناسقة في الماتيريال
    const seedYellow = Color(0xFFE6A100);

    final colorScheme = ColorScheme.fromSeed(
      seedColor: seedYellow, // اللون البذرة المُولّد لباقي الدرجات
      brightness: Brightness.light, // تحديد نمط الألوان ليكون نهارياً/فاتحاً
      primary: const Color(
        0xFFD99B00,
      ), // اللون الرئيسي للتطبيق (الأزرار، الأيقونات الفعالة، الـ AppBar)
      onPrimary: Colors
          .white, // لون النص أو الأيقونات التي تُشرس فوق اللون الرئيسي (Primary) لضمان التباين
      primaryContainer: const Color(
        0xFFFFF3D1,
      ), // خلفية ناعمة خفيفة تستخدم للبطاقات المميزة أو حقول الإدخال
      onPrimaryContainer: const Color(
        0xFF523B00,
      ), // لون النص/الأيقونات التي تُوضع داخل الـ primaryContainer
      secondary: const Color(
        0xFFFF7F3E,
      ), // اللون الثانوي للتركيز على عناصر فرعية (مثل الشارات أو التنبيهات)
      onSecondary:
          Colors.white, // لون النص أو الأيقونات المكتوبة فوق اللون الثانوي
      surface: const Color(
        0xFFFCFBF7,
      ), // اللون الأساسي لخلفيات الشاشات والـ Scaffold (أوف وايت دافئ)
      onSurface: const Color(
        0xFF1F1B16,
      ), // لون النصوص والرموز الأساسية التي تُعرض فوق خلفية الـ surface
    );

    return ThemeData(
      useMaterial3: true, // تفعيل نظام تصميم Material 3 الحديث من جوجل
      colorScheme:
          colorScheme, // تطبيق لوحة الألوان المعرفة أعلاه على كامل الثيم

      scaffoldBackgroundColor:
          colorScheme.surface, // تحديد لون خلفية كافة شاشات التطبيق افتراضياً
      // 🌟 تخصيص لون الـ BottomNavigationBar افتراضياً للثيم الصباحي
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: Colors
            .white, // لون خلفية شريط التنقل السفلي (أبيض صافي ليكون أبرز من Scaffold)
        selectedItemColor:
            colorScheme.primary, // لون العنصر/الأيقونة المحددة حالياً في الشريط
        unselectedItemColor: colorScheme.onSurfaceVariant.withValues(
          alpha: 0.6,
        ), // لون الأيقونات والنصوص غير المحددة (رمادي ناعم)
        type: BottomNavigationBarType
            .fixed, // تثبيت أبعاد وأماكن العناصر لمنع اهتزاز الشريط عند التنقل
        elevation: 8, // درجة ارتفاع الظل لتمييز الشريط عن محتوى الصفحة
      ),

      // 🌟 تخصيص الـ AppBar للثيم الصباحي
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme
            .primary, // جعل خلفية الشريط العلوي باللون الذهبي الرئيسي
        foregroundColor:
            colorScheme.onPrimary, // جعل لون زر الرجوع والأيقونات باللون الأبيض
        elevation: 3, // إعطاء ظل خفيف للـ AppBar لفصله عن محتوى الصفحة
        shadowColor: colorScheme.primary.withValues(
          alpha: 0.3,
        ), // لون الظل مشتق من اللون الرئيسي ليعطي مظهر ناعم
        centerTitle: true, // محاذاة عنوان الصفحة في منتصف الـ AppBar تلقائياً
        scrolledUnderElevation:
            4, // درجة ارتفاع الظل عندما يمر المحتوى (Scroll) أسفل الـ AppBar
        titleTextStyle: TextStyle(
          color: colorScheme
              .onPrimary, // لون عنوان الصفحة (أبيض للتباين مع الذهبي)
          fontSize: AppFontSize.titleMedium, // حجم خط عنوان الصفحة
          fontWeight: FontWeight.bold, // سمك الخط (عريض)
        ),
      ),

      // 🌟 تخصيص الأزرار المرتفعة (ElevatedButton) افتراضياً
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary, // خلفية الزر باللون الرئيسي
          foregroundColor:
              colorScheme.onPrimary, // لون النص والأيقونة داخل الزر (أبيض)
          elevation: 2, // بروز الزر عن الشاشة
          padding: EdgeInsets.symmetric(
            horizontal: 24.rW,
            vertical: 12.rH,
          ), // الهوامش الداخلية للزر
          shape: RoundedRectangleBorder(
            borderRadius: AppRadius.kBorderRadiusLarge, // انحناء حواف الزر الدائرية
          ),
        ),
      ),

      // 🌟 تخصيص البطاقات (Card) افتراضياً
      cardTheme: CardThemeData(
        color: Colors.white, // لون خلفية البطاقة (أبيض ناصع)
        elevation: 1.5, // درجة بروز البطاقة بخفة
        shadowColor: colorScheme.primary.withValues(
          alpha: 0.15,
        ), // ظلال بلمسة أصفر ذهبي ناعم بدلاً من الأسود الحاد
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.r20),
        ), // تدوير زوايا البطاقات
      ),

      // 🌟 تخصيص حقول المدخلات والنصوص (TextField / TextFormField)
      inputDecorationTheme: InputDecorationTheme(
        filled: true, // تفعيل لون الخلفية الداخلي للحقل
        fillColor: colorScheme.primaryContainer.withValues(
          alpha: 0.3,
        ), // لون ملء الحقل (أصفر ناعم جداً)
        border: OutlineInputBorder(
          borderRadius: AppRadius.kBorderRadiusLarge, // تدوير حواف حقل النص
          borderSide: BorderSide
              .none, // إخفاء الحدود الخارجية بالحالة العادية لمظهر عصري مسطح
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadius.kBorderRadiusLarge,
          borderSide: BorderSide(
            color: colorScheme.primary,
            width: 2.rW,
          ), // إظهار حد ذهبي عريض عند التركيز/الكتابة
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 🌙 DARK THEME (الثيم الليلي)
  // ---------------------------------------------------------------------------
  static ThemeData get darkTheme {
    // اللون الخام للثيم الليلي (أصفر أدفأ وهادئ للعين)
    const seedYellowDark = Color(0xFFFFC107);

    final colorScheme = ColorScheme.fromSeed(
      seedColor: seedYellowDark, // اللون البذرة للثيم الليلي
      brightness: Brightness.dark, // ضبط الألوان لتناسب النمط الداكن
      primary: const Color(
        0xFFE5B869,
      ), // أصفر برونزي هادئ وغير مزعج للعين في الظلام
      onPrimary: const Color(0xFF241A08), // نص داكن فوق الأصفر لضمان القراءة
      primaryContainer: const Color(
        0xFF2D2419,
      ), // حاوية داكنة بلمسة خشبية/كاكاو
      onPrimaryContainer: const Color(
        0xFFF3DFBB,
      ), // نص ذهبي ناعم يوضع داخل الـ primaryContainer الداكن
      secondary: const Color(0xFFE0A98B), // لون فرعي مريح للعين
      onSecondary: const Color(0xFF3B1E11), // لون النص فوق العنصر الثانوي
      surface: const Color(
        0xFF1B1917,
      ), // خلفية الـ Scaffold الداكنة (رمادي مخملي مريح وليس أسود حاد)
      onSurface: const Color(
        0xFFE6E1DC,
      ), // لون النصوص الأساسية المضيئة المكتوبة فوق الخلفية الداكنة
    );

    return ThemeData(
      useMaterial3: true, // تفعيل Material 3
      colorScheme: colorScheme, // تطبيق لوحة الألوان الليلية

      scaffoldBackgroundColor:
          colorScheme.surface, // لون خلفية شاشات التطبيق في الوضع الليلي
      // 🌟 تخصيص لون الـ BottomNavigationBar افتراضياً للثيم الليلي
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: const Color(
          0xFF121110,
        ), // لون خلفية أغمق وأعمق من Scaffold لإبراز الشريط في الظلام
        selectedItemColor:
            colorScheme.primary, // لون الأيقونة المحددة (ذهبي هادئ)
        unselectedItemColor: colorScheme.onSurfaceVariant.withValues(
          alpha: 0.6,
        ), // لون الأيقونات غير المحددة (رمادي خافت)
        type: BottomNavigationBarType.fixed, // تثبيت توزيع الأزرار
        elevation: 8, // درجة بروز الظل
      ),

      // 🌟 تخصيص الـ AppBar للثيم الليلي
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme
            .surface, // دمج خلفية الـ AppBar مع لون الشاشة الداكن لراحة العين
        foregroundColor:
            colorScheme.onSurface, // جعل النصوص والأيقونات فاتحة ومضيئة
        elevation: 0, // إزالة الظل لمظهر مسطح وأنيق بالوضع الليلي
        shadowColor: Colors.black.withValues(
          alpha: 0.2,
        ), // ظل أسود خفيف جداً عند السحب
        centerTitle: true, // توسيط العنوان
        scrolledUnderElevation: 2, // ارتفاع الظل عند التمرير أسفله
        titleTextStyle: TextStyle(
          color: colorScheme.onSurface, // لون عنوان الصفحة باللون المضيء المريح
          fontSize: AppFontSize.titleMedium, // حجم الخط
          fontWeight: FontWeight.bold, // سمك الخط
        ),
      ),

      // 🌟 تخصيص الأزرار المرتفعة (ElevatedButton) في الثيم الليلي
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor:
              colorScheme.primary, // خلفية الزر باللون البرونزي/الذهبي الهادئ
          foregroundColor: colorScheme.onPrimary, // لون النص الداكن فوق الزر
          elevation: 2, // البروز
          shadowColor: colorScheme.primary.withValues(
            alpha: 0.15,
          ), // هالة ظل خفيفة بلون الزر
          padding: EdgeInsets.symmetric(
            horizontal: 24.rW,
            vertical: 12.rH,
          ), // الهوامش الداخلية
          shape: RoundedRectangleBorder(
            borderRadius: AppRadius.kBorderRadiusLarge, // تدوير حواف الزر
          ),
        ),
      ),

      // 🌟 تخصيص البطاقات (Card) في الثيم الليلي
      cardTheme: CardThemeData(
        color: const Color(
          0xFF25221F,
        ), // لون خلفية الكارت (أفتح بدرجة بسيطة من خلفية Scaffold لإعطاء عمق)
        elevation: 2, // بروز الكارت
        shadowColor: Colors.black.withValues(alpha: 0.3), // ظلال سوداء ناعمة
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.r20),
        ), // تدوير زوايا الكروت
      ),

      // 🌟 تخصيص حقول المدخلات (TextField) في الثيم الليلي
      inputDecorationTheme: InputDecorationTheme(
        filled: true, // تفعيل التعبئة الداخلية
        fillColor: colorScheme.primaryContainer.withValues(
          alpha: 0.25,
        ), // لون خلفية الحقل داكن وناعم
        border: OutlineInputBorder(
          borderRadius: AppRadius.kBorderRadiusLarge, // تدوير الحواف
          borderSide: BorderSide.none, // بدون حدود خارجية افتراضياً
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadius.kBorderRadiusLarge,
          borderSide: BorderSide(
            color: colorScheme.primary,
            width: 1.5.rW,
          ), // تحديد الحقل بالذهبي عند الكتابة
        ),
      ),
    );
  }
}
