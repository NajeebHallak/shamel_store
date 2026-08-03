import 'package:flutter/material.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';

class MyAppBar extends StatelessWidget implements PreferredSizeWidget {
  const MyAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return CustomPaint(
      painter: CurvedAppBarPainter(
        backgroundColor: colorScheme.primary, // لون خلفية الـ AppBar
        borderColor:
            colorScheme.secondary, // لون الحافة المميز (أو أسطع من الـ primary)
        borderWidth: 3.5, // سمك الحافة
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
            bottom: 25.0.rH,
          ), // رفع النص قليلاً ليتوسط الانحناء العميق
          child: Center(
            child: SizedBox(
              // height: MediaQuery.of(context).size.height * 0.8,
              width: AppResponsive.w(60),
              child: Image.asset('assets/images/logo.png', fit: BoxFit.cover),
            ),
            //  Text(
            //   AppLocalizations.of(context)!.alAtrashStore,
            //   style: AppTextStyle.textStyleTitleBold(context),
            // ),
          ),
        ),
      ),
    );
  }

  // زيادة الارتفاع ليعطي حربة أكبر للانحناء العميق
  @override
  Size get preferredSize => Size.fromHeight(120.rH);
}

class CurvedAppBarPainter extends CustomPainter {
  final Color backgroundColor;
  final Color borderColor;
  final double borderWidth;

  CurvedAppBarPainter({
    required this.backgroundColor,
    required this.borderColor,
    this.borderWidth = 3.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // 1. رسم المسار (Path) للمنحنى العميق
    Path path = Path();
    path.lineTo(
      0,
      size.height - 50,
    ); // البداية من اليسار بارتفاع أقصر للانحناء العميق

    // نقطة التحكم بالانحناء (تم زيادة الـ dy لجعل الانحناء أكبر وأعمق)
    var controlPoint = Offset(size.width / 2, size.height + 35);
    var endPoint = Offset(size.width, size.height - 50);

    path.quadraticBezierTo(
      controlPoint.dx,
      controlPoint.dy,
      endPoint.dx,
      endPoint.dy,
    );

    path.lineTo(size.width, 0);
    path.close();

    // 2. رسم خلفية الـ AppBar
    Paint backgroundPaint = Paint()
      ..color = backgroundColor
      ..style = PaintingStyle.fill;

    canvas.drawPath(path, backgroundPaint);

    // 3. رسم الحافة/الحدود (Border) المتناسقة تماماً مع نفس المنحنى
    Paint borderPaint = Paint()
      ..color = borderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = borderWidth;

    // مسار مخصص للحافة السفلية فقط لكي لا ترسم خطاً في الأعلى
    Path borderPath = Path();
    borderPath.moveTo(0, size.height - 50);
    borderPath.quadraticBezierTo(
      controlPoint.dx,
      controlPoint.dy,
      endPoint.dx,
      endPoint.dy,
    );

    canvas.drawPath(borderPath, borderPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
