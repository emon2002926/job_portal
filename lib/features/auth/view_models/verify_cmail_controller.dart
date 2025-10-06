import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../../../core/constants/app_constant.dart';
import '../../../routes/app_routes.dart';

class VerifyEmailController extends GetxController {
  final emailController = TextEditingController();
  final isLoading = false.obs;

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }

  Future<void> sendVerificationCode(BuildContext context) async {
    if (emailController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter your email'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    isLoading.value = true;

    final url = Uri.parse("${AppConstant.instance.baseUrl}${AppConstant.instance.forgotPasswordEndpoint}");

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": emailController.text.trim()}),
      );

      final body = jsonDecode(response.body);

      if (response.statusCode == 200) {
        // ✅ Success flow
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Verification code sent!'),
            backgroundColor: Color(0xFF4CAF50),
          ),
        );

        // Navigate to verify code screen with the email
        Get.toNamed(
          AppRoutes.verifyCodePage,
          arguments: {'email': emailController.text},
        );
      } else if (response.statusCode == 400) {
        // ❌ Validation error (e.g., email not found)
        String errorMessage = "";
        if (body is Map<String, dynamic> && body.containsKey("email")) {
          final emailErrors = body["email"];
          if (emailErrors is List && emailErrors.isNotEmpty) {
            errorMessage = emailErrors.join(", ");
          }
        }

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(errorMessage.isNotEmpty ? errorMessage : "Invalid email"),
            backgroundColor: Colors.red,
          ),
        );
      } else {
        // ❓ Unexpected response
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Unexpected error: ${response.statusCode}"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Something went wrong: $e"),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      isLoading.value = false;
    }
  }
}
