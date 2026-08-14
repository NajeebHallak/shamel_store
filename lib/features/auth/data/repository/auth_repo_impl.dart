import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/core/services/api_server.dart';
import 'package:al_attrash/core/services/cache_helper.dart';
import 'package:al_attrash/core/services/token_decoder_service.dart';
import 'package:al_attrash/features/auth/data/model/login_model.dart';
import 'package:al_attrash/features/auth/data/model/sign_up_model.dart';
import 'package:al_attrash/features/auth/domain/repository/auth_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../../core/utils/consts.dart';

class AuthRepoImpl implements AuthRepo {
  final ApiServer apiServer;

  AuthRepoImpl(this.apiServer);
  // ميثود مساعدة لجلب التوكن عند كل طلب
  String get _token => CacheHelper.getData(key: Consts.kTheToken) ?? '';
  @override
  Future<Either<Failure, LoginModel>> Login({
    required String name,
    required String password,
    required String fulName,
  }) async {
    try {
      Map<String, dynamic> theData = await apiServer.post(
        endpoint: 'Auth/Login',
        theBody: {
          "userName": name,
          "password": password,
          "userNameOrEmail": fulName,
        },
        token: _token,
      );
      LoginModel loginModel = LoginModel.fromJson(theData);
      await CacheHelper.saveData(
        key: Consts.kTheToken,
        value: loginModel.token,
      );
      await CacheHelper.saveData(key: Consts.kNameKye, value: fulName);
      // 1. فك التشفير والحصول على البيانات في متغيرات مفهومة
      UserTokenData? userData = TokenDecoderService.decodeToken(
        loginModel.token,
      );

      if (userData != null) {
        print('رقم المستخدم: ${userData.userId}');
        await CacheHelper.saveData(
          key: Consts.kTheUserId,
          value: userData.userId,
        );
        print('اسم المستخدم: ${userData.username}');
        print('البريد الإلكتروني: ${userData.email}');
        print('صلاحية المستخدم: ${userData.role}'); // سيعطيك "Admin"
        print('هل هو أدمن؟: ${userData.isAdmin}'); // سيعطيك true
        await CacheHelper.saveData(
          key: Consts.kIsAdmin,
          value: userData.isAdmin,
        );
        print('تاريخ الانتهاء: ${userData.expirationDate}'); // تاريخ الصلاحية

        // 2. يمكنك الآن استخدام userData.userId مباشرة عند إنشاء الطلبات!
      } else {
        print('الـ Token غير صالح أو منتهي الصلاحية');
      }
      return right(loginModel);
    } catch (error) {
      if (error is DioException) {
        return Left(ServerFailure.fromDioError(error));
      }
      return Left(ServerFailure(error.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> SignUp({
    required SignUpModel signUpModel,
  }) async {
    try {
      // print(signUpModel.toJson());
      Map<String, dynamic> theData = await apiServer.post(
        endpoint: 'Auth/Register',
        theBody: signUpModel.toJson(),
        token: _token,
      );

      String theResult = theData['message'];
      return right(theResult);
    } catch (error) {
      if (error is DioException) {
        return left(ServerFailure.fromDioError(error));
      }
      return Left(ServerFailure(error.toString()));
    }
  }
}
