import 'package:jwt_decoder/jwt_decoder.dart';

/// كائن يحمل بيانات المستخدم المستخرجة من الـ Token بأسماء واضحة ومفهومة
class UserTokenData {
  final String userId;
  final String username;
  final String email;
  final String role;
  final DateTime? expirationDate;
  final String issuer;
  final String audience;

  UserTokenData({
    required this.userId,
    required this.username,
    required this.email,
    required this.role,
    this.expirationDate,
    required this.issuer,
    required this.audience,
  });

  /// تحويل الـ Map القادمة من فك تشفير الـ JWT إلى كائن مفهوم
  factory UserTokenData.fromJwtMap(Map<String, dynamic> jwtMap) {
    // استخراج تاريخ الانتهاء وتحويله من Unix Timestamp إلى DateTime
    DateTime? expDate;
    if (jwtMap['exp'] != null) {
      expDate = DateTime.fromMillisecondsSinceEpoch(
        (jwtMap['exp'] as int) * 1000,
        isUtc: true,
      ).toLocal();
    }

    return UserTokenData(
      userId:
          jwtMap['http://schemas.xmlsoap.org/ws/2005/05/identity/claims/nameidentifier'] ??
          '',
      username:
          jwtMap['http://schemas.xmlsoap.org/ws/2005/05/identity/claims/name'] ??
          '',
      email:
          jwtMap['http://schemas.xmlsoap.org/ws/2005/05/identity/claims/emailaddress'] ??
          '',
      role:
          jwtMap['http://schemas.microsoft.com/ws/2008/06/identity/claims/role'] ??
          'User',
      expirationDate: expDate,
      issuer: jwtMap['iss'] ?? '',
      audience: jwtMap['aud'] ?? '',
    );
  }

  /// للتحقق مما إذا كان المستخدم أدمن أم لا
  bool get isAdmin => role.toLowerCase() == 'admin';

  @override
  String toString() {
    return 'UserTokenData(userId: $userId, username: $username, email: $email, role: $role, expirationDate: $expirationDate)';
  }
}

/// خدمة فك تشفير والتعامل مع الـ Token
class TokenDecoderService {
  /// فك تشفير الـ JWT Token واستخراج البيانات في كائن UserTokenData
  static UserTokenData? decodeToken(String token) {
    try {
      if (token.isEmpty || JwtDecoder.isExpired(token)) {
        return null;
      }

      final Map<String, dynamic> decodedJwt = JwtDecoder.decode(token);
      return UserTokenData.fromJwtMap(decodedJwt);
    } catch (e) {
      // يمكنك طباعة الخطأ أو التعامل معه حسب نظام الـ Logging لديك
      print('خطأ أثناء فك تشفير الـ Token: $e');
      return null;
    }
  }

  /// التحقق من صلاحية الـ Token (هل انتهت مدته؟)
  static bool isTokenExpired(String token) {
    try {
      return JwtDecoder.isExpired(token);
    } catch (_) {
      return true;
    }
  }

  /// متبقي وقت صلاحية الـ Token
  static Duration getTokenRemainingTime(String token) {
    try {
      return JwtDecoder.getRemainingTime(token);
    } catch (_) {
      return Duration.zero;
    }
  }
}
