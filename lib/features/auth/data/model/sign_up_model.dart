class SignUpModel {
  final String userName;
  final String email;
  final String password;
  final String confirmPassword;
  final String fullName;
  final int role;

  SignUpModel({
    required this.userName,
    required this.email,
    required this.password,
    required this.confirmPassword,
    required this.fullName,
    this.role = 1, // 0 للعميل العادي كما هو محدد بالـ API
  });

  Map<String, dynamic> toJson() {
    return {
      'userName': userName,
      'email': email,
      'password': password,
      'confirmPassword': confirmPassword,
      'fullName': fullName,
      'role': role,
    };
  }
}
