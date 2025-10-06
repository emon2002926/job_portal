
class SignUpRequestModel {
  final String email;
  final String fullName;
  final String phoneNumber;
  final String password;
  final String password2;

  SignUpRequestModel({
    required this.email,
    required this.fullName,
    required this.phoneNumber,
    required this.password,
    required this.password2,

  });

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'full_name': fullName,
      'phone_number': phoneNumber,
      'password': password,
      'password2': password2,
    };
  }
}
