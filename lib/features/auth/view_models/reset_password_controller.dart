import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../routes/app_routes.dart';

import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../core/constants/app_constant.dart';

class ResetPasswordController extends GetxController {
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  var isLoading = false.obs;
  late String email;
  late String otpCode;

  @override
  void onInit() {
    super.onInit();
    email = Get.arguments["email"];
    otpCode = Get.arguments["otpCode"];
    print("Email received: $email");
    print("OTP Code received: $otpCode");
  }

  Future<void> resetPassword() async {
    final newPassword = newPasswordController.text.trim();
    final confirmPassword = confirmPasswordController.text.trim();

    if (newPassword.isEmpty || confirmPassword.isEmpty) {
      Get.snackbar("Error", "Please fill in all fields");
      return;
    }

    if (newPassword != confirmPassword) {
      Get.snackbar("Error", "Passwords do not match");
      return;
    }

    isLoading.value = true;

    final url = Uri.parse(
        "${AppConstant.instance.baseUrl}${AppConstant.instance.resetPasswordEndpoint}");

    final body = {
      "email": email,
      "code": otpCode,
      "new_password": newPassword,
      "new_password2": confirmPassword,
    };

    // Debug logs
    print("Reset Password URL: $url");
    print("Request Body: ${jsonEncode(body)}");

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(body),
      );

      // Debug logs
      print("Response Status Code: ${response.statusCode}");
      print("Response Body: ${response.body}");

      isLoading.value = false;

      if (response.statusCode == 200) {
        // Parse the response to get tokens if needed
        final responseData = jsonDecode(response.body);

        // Optional: Store tokens if needed
        if (responseData.containsKey('tokens')) {
          // Store tokens in local storage or secure storage
          // await storageService.saveTokens(responseData['tokens']);
        }

        Get.snackbar(
          "Success",
          responseData["message"] ?? "Password reset successfully!",
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );

        // Navigate to login after a short delay
        await Future.delayed(const Duration(seconds: 1));
        Get.offAllNamed(AppRoutes.login);
      } else {
        // Enhanced error handling
        try {
          final errorData = jsonDecode(response.body);
          String errorMessage = "";

          // Check various error formats
          if (errorData is Map) {
            if (errorData.containsKey("message")) {
              errorMessage = errorData["message"];
            } else if (errorData.containsKey("non_field_errors")) {
              errorMessage = (errorData["non_field_errors"] as List).join(", ");
            } else if (errorData.containsKey("error")) {
              errorMessage = errorData["error"];
            } else if (errorData.containsKey("email")) {
              errorMessage = "Email: ${errorData["email"]}";
            } else if (errorData.containsKey("code")) {
              errorMessage = "Code: ${errorData["code"]}";
            } else if (errorData.containsKey("new_password")) {
              errorMessage = "Password: ${errorData["new_password"]}";
            } else {
              errorMessage = errorData.toString();
            }
          } else {
            errorMessage = response.body;
          }

          Get.snackbar(
            "Error",
            errorMessage.isEmpty ? "Failed to reset password" : errorMessage,
            backgroundColor: Colors.red,
            colorText: Colors.white,
            duration: const Duration(seconds: 4),
          );
        } catch (e) {
          Get.snackbar(
            "Error",
            "Server error: ${response.body}",
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        }
      }
    } catch (e) {
      isLoading.value = false;
      print("Exception: $e");
      Get.snackbar(
        "Error",
        "Failed to connect to server: $e",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  @override
  void onClose() {
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}