import 'package:dio/dio.dart';

class ApiServer {
  final Dio _dio;
  String _baseUrl = 'http://ecommercewask.runasp.net/api/';
  ApiServer({required Dio dio}) : _dio = dio {
    // ضبط إعدادات Dio الأساسية لمنع التوجيه المكسور الذي يحذف التوكن
    _dio.options.baseUrl = _baseUrl;
    _dio.options.connectTimeout = const Duration(seconds: 15);
    _dio.options.receiveTimeout = const Duration(seconds: 15);
    _dio.options.followRedirects = false; // لمنع تحويل http إلى https المكسور
    _dio.options.validateStatus = (status) => status != null && status < 500;
  }

  Future<Map<String, dynamic>> post({
    required endpoint,
    required Object theBody,
    required String token,
  }) async {
    // print("$_baseUrl$endpoind");
    // تجهيز الهيدرز وإضافة التوكن إن وجد
    final options = Options(
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );
    // print(
    //   'the token is............................................................... $token',
    // );

    Response response = await _dio.post(
      endpoint,
      data: theBody,
      options: options,
    );
    // print("Status Code:          ${response.statusCode}");

    Map<String, dynamic> theData = response.data;

    return theData;
  }

  /// طلب GET مخصص للبيانات المحمية التي تتطلب توكن
  Future<dynamic> get({required String endpoint, required String token}) async {
    final options = Options(
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    Response response = await _dio.get(endpoint, options: options);

    // 🟢 طباعة رقم الحالة عند نجاح الطلب
    print("Status Code: ${response.statusCode}");

    // ✅ ارجاع response.data مباشرة بدون تحديد نوع إجباري (سواء كانت Map أو List)
    return response.data;
  }

  Future<Map<String, dynamic>> delete({
    required String endpoint,
    Object? theBody,
    required String token,
  }) async {
    final options = Options(
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    Response response = await _dio.delete(
      endpoint,
      data: theBody,
      options: options,
    );

    print("Status Code: ${response.statusCode}");

    // إذا كان السيرفر يعيد بيانات فعلياً (مثل Map)
    if (response.data != null && response.data is Map<String, dynamic>) {
      return response.data;
    }

    // إذا كانت الاستجابة فارغة (204 No Content أو Body فارغ)
    return {'status': true, 'message': 'Deleted successfully'};
  }

  Future<dynamic> put({
    required endpoint,
    required Object body,
    required String token,
  }) async {
    Options options = Options(
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );
    Response response = await _dio.put(
      endpoint,
      data: body, // Dio يقوم بعمل jsonEncode تلقائياً للميلود من نوع Map
      options: options,
    );
    dynamic theData = response.data;
    return theData;
  }
}
