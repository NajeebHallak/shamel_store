class LoginModel {
  final String token;

  LoginModel({required this.token});

  factory LoginModel.fromJson(json) {
    return LoginModel(token: json['token']);
  }
}
