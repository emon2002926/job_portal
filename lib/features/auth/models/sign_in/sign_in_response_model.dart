class LoginResponseModel {
  final String access;
  final String refresh;
  final bool drivingLicense;

  LoginResponseModel({
    required this.access,
    required this.refresh,
    required this.drivingLicense,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      access: json['access'] ?? '',
      refresh: json['refresh'] ?? '',
      drivingLicense: json['driving_license'] ?? false, // Default to false if not present
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'access': access,
      'refresh': refresh,
      'driving_license': drivingLicense,
    };
  }
}