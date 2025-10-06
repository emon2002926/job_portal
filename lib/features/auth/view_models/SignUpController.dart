import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../../core/util/api_exception.dart';
import '../../../core/widgets/snackbar/custom_snackbar.dart';
import '../../../routes/app_routes.dart';
import 'package:flutter/material.dart';
import '../data/sign_in/sign_in_data_source.dart';
import '../data/sign_in/sign_in_repository.dart';
import '../data/sign_up/singup_data_source.dart';
import '../data/sign_up/singup_repository.dart';
import '../models/sign_in/sign_in_request_model.dart';
import '../models/sign_up/sign_up_request_model.dart';
class SingUpController extends GetxController {
  // Create repository instance directly
  final SingUpRepository singUpRepository = SingUpRepository(SignUpDataSourceImpl());
  final SignInRepository loginRepository =
  SignInRepository(LoginDataSourceImpl());

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final nameFocusNode = FocusNode();
  final emailFocusNode = FocusNode();
  final phoneFocusNode = FocusNode();
  final passwordFocusNode = FocusNode();
  final confirmPasswordFocusNode = FocusNode();

  final isLoading = false.obs;
  final errorMessage = ''.obs;

  // Password visibility observables
  final isPasswordVisible = false.obs;
  final isConfirmPasswordVisible = false.obs;

  // Method to toggle password visibility
  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  // Method to toggle confirm password visibility
  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;
  }

  bool _validateForm() {
    if (nameController.text.isEmpty) {
      FocusScope.of(Get.context!).requestFocus(nameFocusNode);
      errorMessage.value = "Full name is required";
      return false;
    }
    if (emailController.text.isEmpty) {
      FocusScope.of(Get.context!).requestFocus(emailFocusNode);
      errorMessage.value = "Email is required";
      return false;
    }
    if (phoneController.text.isEmpty) {
      FocusScope.of(Get.context!).requestFocus(phoneFocusNode);
      errorMessage.value = "Phone number is required";
      return false;
    }
    if (passwordController.text.isEmpty) {
      FocusScope.of(Get.context!).requestFocus(passwordFocusNode);
      errorMessage.value = "Password is required";
      return false;
    }
    if (confirmPasswordController.text.isEmpty) {
      FocusScope.of(Get.context!).requestFocus(confirmPasswordFocusNode);
      errorMessage.value = "Confirm password is required";
      return false;
    }
    if (passwordController.text != confirmPasswordController.text) {
      FocusScope.of(Get.context!).requestFocus(confirmPasswordFocusNode);
      errorMessage.value = "Passwords do not match";
      return false;
    }
    return true;
  }

  void signUp() async {
    if (!_validateForm()) {
      CustomSnackbar.showSnackbar(Get.context!, "Error", errorMessage.value);
      return;
    }

    isLoading.value = true;
    errorMessage.value = ''; // Clear previous errors

    try {
      // Create the sign up request model
      final signUpRequest = SignUpRequestModel(
        email: emailController.text.trim(),
        fullName: nameController.text.trim(),
        phoneNumber: phoneController.text.trim(),
        password: passwordController.text,
        password2: confirmPasswordController.text,
      );

      // Make the API call
      final response = await singUpRepository.signUp(signUpRequest);

      if (response != null) {
        // Check if it's a success response
        if (response.message != null) {
          // Success case
          CustomSnackbar.showSnackbar(
            Get.context!,
            "Success",
            response.message!,
          );

          _autoLogin();
          // Clear form fields on success
          // _clearForm();

          // Navigate to success screen or login
          // Get.offAllNamed(AppRoutes.login);
          // OR
          // Get.offAllNamed(AppRoutes.emailVerification);

        } else if (response.errors != null && response.errors!.isNotEmpty) {
          // Validation errors from server
          errorMessage.value = response.errorMessage;
          CustomSnackbar.showSnackbar(
            Get.context!,
            "Validation Error",
            response.errorMessage,
          );
        }
      }
    } on ApiException catch (apiError) {
      // Handle specific API exceptions (401, 403, 500, etc.)
      errorMessage.value = apiError.message;
      CustomSnackbar.showSnackbar(
        Get.context!,
        "Error",
        apiError.message,
      );
    } catch (e) {
      // Handle other exceptions (network, parsing, etc.)
      errorMessage.value = "An unexpected error occurred. Please try again.";
      CustomSnackbar.showSnackbar(
        Get.context!,
        "Error",
        errorMessage.value,
      );

      // Log the actual error for debugging
      print("SignUp Error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  // Auto-login method after successful signup
  Future<void> _autoLogin() async {
    final loginRequest = LoginRequestModel(
      email: emailController.text.trim(),
      password: passwordController.text.trim(),
    );

    try {
      final response = await loginRepository.login(loginRequest);

      if (response?.access.isNotEmpty ?? false) {
        // You can now access the driving license status
        print("Driving license status: ${response!.drivingLicense}");

        // Clear form after successful login
        _clearForm();

        // Navigate based on driving license status or other logic
        if (response.drivingLicense == true) {
          // User has driving license - proceed normally
          Get.offAllNamed(AppRoutes.homePage);
        } else {
          // User doesn't have driving license - maybe show different flow
          Get.offAllNamed(AppRoutes.riderRegulations); // or different route
        }
      } else {
        _clearForm();
        Get.offAllNamed(AppRoutes.singIn);
        CustomSnackbar.showSnackbar(Get.context!, "Error", "Auto-login failed. Please login manually.");
      }
    } on ApiException catch (e) {
      _clearForm();
      Get.offAllNamed(AppRoutes.singIn);
      CustomSnackbar.showSnackbar(Get.context!, "Error", "Auto-login failed: ${e.message}");
      print("API Error: ${e.statusCode} - ${e.message}");
    } catch (e) {
      _clearForm();
      Get.offAllNamed(AppRoutes.singIn);
      CustomSnackbar.showSnackbar(Get.context!, "Error", "Auto-login failed. Please login manually.");
      print("Error: $e");
    }
  }

  // Helper method to clear form fields
  void _clearForm() {
    nameController.clear();
    emailController.clear();
    phoneController.clear();
    passwordController.clear();
    confirmPasswordController.clear();
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    nameFocusNode.dispose();
    emailFocusNode.dispose();
    phoneFocusNode.dispose();
    passwordFocusNode.dispose();
    confirmPasswordFocusNode.dispose();
    super.onClose();
  }
}