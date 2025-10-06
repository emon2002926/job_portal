import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../../../core/constants/app_constant.dart';
import '../../../routes/app_routes.dart';
class OtpVerificationController extends GetxController {
  final otpControllers = List.generate(6, (_) => TextEditingController());
  final focusNodes = List.generate(6, (_) => FocusNode());
  final isLoading = false.obs;

  String get otpCode =>
      otpControllers.map((controller) => controller.text).join();

  void onOtpChanged(String value, int index) {
    if (value.length == 1 && index < 5) {
      focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      focusNodes[index - 1].requestFocus();
    }
  }

  Future<void> verifyCode(String email) async {
    if (otpCode.length != 6) {
      Get.snackbar(
        "Error",
        "Please enter the full 6-digit code.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    isLoading.value = true;

    final url = Uri.parse("${AppConstant.instance.baseUrl}${AppConstant.instance.verifyCodeEndpoint}");

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "email": email,
          "code": int.tryParse(otpCode) ?? 0,
        }),
      );

      final body = jsonDecode(response.body);

      if (response.statusCode == 200) {
        // ✅ Success
        Get.snackbar(
          "Success",
          "Code verified!",
          backgroundColor: const Color(0xFF4CAF50),
          colorText: Colors.white,
        );

        Get.toNamed(AppRoutes.resetPassword, arguments: {"email": email,"otpCode": otpCode});
      } else if (response.statusCode == 400) {
        // ❌ Error (e.g., expired code)
        String errorMessage = "";
        if (body is Map<String, dynamic> && body.containsKey("non_field_errors")) {
          final errors = body["non_field_errors"];
          if (errors is List && errors.isNotEmpty) {
            errorMessage = errors.join(", ");
          }
        }

        Get.snackbar(
          "Error",
          errorMessage.isNotEmpty ? errorMessage : "Invalid verification code",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      } else {
        Get.snackbar(
          "Error",
          "Unexpected error: ${response.statusCode}",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        "Error",
        "Something went wrong: $e",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void resendOtp(String email) {
    // Here you would call your resend OTP API endpoint
    Get.snackbar(
      "OTP Sent",
      "OTP resent to $email.",
      backgroundColor: Colors.blueAccent,
      colorText: Colors.white,
    );
  }

  @override
  void onClose() {
    for (var controller in otpControllers) {
      controller.dispose();
    }
    for (var node in focusNodes) {
      node.dispose();
    }
    super.onClose();
  }
}
