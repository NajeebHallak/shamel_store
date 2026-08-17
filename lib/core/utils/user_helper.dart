// lib/core/utils/user_helper.dart
import 'package:al_attrash/core/services/cache_helper.dart';
import 'package:al_attrash/core/utils/consts.dart';

abstract class UserHelper {
  static String get userFirstName {
    final String rawName = CacheHelper.getData(key: Consts.kNameKye) ?? '';
    final trimmedName = rawName.trim();

    if (trimmedName.isEmpty) return 'زائرنا العزيز';
    return trimmedName.split(' ').first;
  }
}
