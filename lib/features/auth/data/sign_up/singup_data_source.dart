import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../core/constants/app_constant.dart';
import '../../../../core/util/api_exception.dart';
import '../../models/sign_up/sign_up_request_model.dart';
import '../../models/sign_up/sign_up_response_model.dart';
// Abstract class
abstract class SignUpDataSource {
  Future<SignUpResponseModel?> signUp(SignUpRequestModel signUpRequest);
}

// Concrete implementation
class SignUpDataSourceImpl implements SignUpDataSource {
  @override
  Future<SignUpResponseModel?> signUp(SignUpRequestModel signUpRequest) async {
    final url = Uri.parse(
      '${AppConstant.instance.baseUrl}${AppConstant.instance.singUpEndpoint}',
    );

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: json.encode(signUpRequest.toJson()),
      );

      final body = json.decode(response.body);

      switch (response.statusCode) {
        case 201: // Success
        case 200:
          return SignUpResponseModel.fromJson(body);

        case 400: // Validation errors → don’t throw, just parse
          return SignUpResponseModel.fromJson(body);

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


// abstract class SingUpDataSource {
//
//   Future<SignUpResponseModel?> signUp (SignUpRequestModel singUpRequestModel);
// }
//
// class SignUpDataSourceImpl implements SingUpDataSource {
//   @override
//   Future<SignUpResponseModel?> signUp(SignUpRequestModel singUpRequest) async{
//     final url = Uri.parse("${AppConstant.instance.baseUrl}${AppConstant.instance.singUpEndpoint}");
//     try{
//       final response = await http.post(
//           url,
//           headers: {"Content-Type": "application/json"},
//           body: json.encode(singUpRequest.toJson())
//       );
//       if(response.statusCode == 201){
//         final signUpResponse = SignUpResponseModel.fromJson(json.decode(response.body));
//         return signUpResponse;
//       }else{
//         print('Failed response body: ${response.body}');
//
//       }
//     }catch(e){
//       throw Exception("API Error: $e");
//     }
//   }
//
// }