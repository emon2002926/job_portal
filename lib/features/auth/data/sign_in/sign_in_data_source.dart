
import 'dart:convert';

import 'package:http/http.dart' as http;
import '../../../../core/constants/app_constant.dart';
import '../../../../core/constants/storage_service.dart';
import '../../../../core/util/api_exception.dart';
import '../../models/sign_in/sign_in_request_model.dart';
import '../../models/sign_in/sign_in_response_model.dart';

abstract class SignInDataSource {
  Future<LoginResponseModel?> login(LoginRequestModel loginRequest);
}

class LoginDataSourceImpl implements SignInDataSource {
  @override
  Future<LoginResponseModel?> login(LoginRequestModel loginRequest) async {
    final url = Uri.parse(
      '${AppConstant.instance.baseUrl}${AppConstant.instance.loginEndpoint}',
    );

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: json.encode(loginRequest.toJson()),
      );

      final body = json.decode(response.body);

      switch (response.statusCode) {
        case 200:
          final loginResponse = LoginResponseModel.fromJson(body);
          StorageService.saveTokens(loginResponse.access, loginResponse.refresh);

          // Optionally save driving license status
          if(loginResponse.drivingLicense){
            StorageService.saveDrivingLicenseStatus(loginResponse.drivingLicense);
          }
          return loginResponse;

        case 400:
          throw ApiException(400, body['detail'] ?? "Bad Request");

        case 401:
          throw ApiException(401, body['detail'] ?? "Unauthorized - Invalid credentials");

        case 403:
          throw ApiException(403, body['detail'] ?? "Forbidden - Access denied");

        case 404:
          throw ApiException(404, "Endpoint not found");

        case 500:
          throw ApiException(500, "Server error. Please try again later.");

        default:
          throw ApiException(response.statusCode, body['detail'] ?? "Unexpected error");
      }
    } catch (e) {
      throw Exception("API Error: $e");
    }
  }
}
