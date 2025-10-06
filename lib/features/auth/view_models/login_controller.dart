import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../../core/util/api_exception.dart';
import '../../../core/widgets/snackbar/custom_snackbar.dart';
import '../../../routes/app_routes.dart';
import 'package:flutter/material.dart';
import '../data/sign_in/sign_in_data_source.dart';
import '../data/sign_in/sign_in_repository.dart';
import '../models/sign_in/sign_in_request_model.dart';

class LoginController extends GetxController {
  final SignInRepository repository =
  SignInRepository(LoginDataSourceImpl());

  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final usernameFocusNode = FocusNode();
  final passwordFocusNode = FocusNode();

  final isLoading = false.obs;
  final errorMessage = ''.obs;
  final userErrorMessage = ''.obs;
  final box = GetStorage();
  final isPasswordVisible = false.obs;

  // Method to toggle password visibility
  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  bool _validateForm() {
    if (usernameController.text.isEmpty) {
      FocusScope.of(Get.context!).requestFocus(usernameFocusNode);
      errorMessage.value = "Username is required";
      return false;
    }
    if (passwordController.text.isEmpty) {
      FocusScope.of(Get.context!).requestFocus(passwordFocusNode);
      errorMessage.value = "Password is required";
      return false;
    }
    return true;
  }

  void navigateToSingInPage() {
    Get.toNamed(AppRoutes.singIn);
  }

  void login() async {
    if (!_validateForm()) {
      CustomSnackbar.showSnackbar(Get.context!,
          "Error",
          errorMessage.value);
      return;
    }
    isLoading.value = true;
    final loginRequest = LoginRequestModel(
      email: usernameController.text.trim(),
      password: passwordController.text.trim(),
    );

    try {
      final response = await repository.login(loginRequest);
      isLoading.value = false;

      if (response?.access.isNotEmpty ?? false) {
        // You can now access the driving license status
        print("Driving license status: ${response!.drivingLicense}");

        // Navigate based on driving license status or other logic
        if (response.drivingLicense == true) {
          // User has driving license - proceed normally
          Get.offAllNamed(AppRoutes.homePage);
        } else {
          // User doesn't have driving license - maybe show different flow
          Get.offAllNamed(AppRoutes.riderRegulations); // or different route
        }
      } else {
        errorMessage.value = "Invalid credentials or network issue";
        userErrorMessage.value = errorMessage.value;
        CustomSnackbar.showSnackbar(Get.context!, "Error", errorMessage.value);
      }
    } on ApiException catch (e) {
      isLoading.value = false;
      errorMessage.value = e.message;
      userErrorMessage.value = e.message;
      CustomSnackbar.showSnackbar(Get.context!, "Error", errorMessage.value);
      print("API Error: ${e.statusCode} - ${e.message}");
    } catch (e) {
      isLoading.value = false;
      errorMessage.value = " $e";
      userErrorMessage.value = e.toString();
      CustomSnackbar.showSnackbar(Get.context!, "Error", "No active account found with the given credentials");
      print("Error3: $e");
    }
  }

  void navigateToForgetPassword() {
    Get.toNamed(AppRoutes.verifyEmail);
  }

  @override
  void onClose() {
    usernameController.dispose();
    passwordController.dispose();
    usernameFocusNode.dispose();
    passwordFocusNode.dispose();
    super.onClose();
  }
}