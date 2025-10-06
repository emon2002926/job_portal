import 'package:job_portal/features/auth/data/sign_up/singup_data_source.dart';
import '../../models/sign_up/sign_up_request_model.dart';
import '../../models/sign_up/sign_up_response_model.dart';

class SingUpRepository {
  final SignUpDataSource dataSource;
  SingUpRepository(this.dataSource);
  Future<SignUpResponseModel?> signUp(SignUpRequestModel signUpRequest) {
    return dataSource.signUp(signUpRequest);
  }
}