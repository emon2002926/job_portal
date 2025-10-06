import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/buttons/app_button.dart';
import '../../../core/widgets/text/app_text.dart';
import '../../../core/widgets/text/text_field/AppTextFiled.dart';
import '../../../routes/app_routes.dart';
import '../view_models/login_controller.dart';


class SignInScreen extends StatelessWidget {
  SignInScreen({super.key});
  final controller = Get.put(LoginController()); // Binding the controller

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      // appBar: BuildAppBar(showBackButton: false,),
      backgroundColor: AppColors.instance.appBackground,

      body: SafeArea(

        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.10),
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [

                  AppTextField(
                    hintText: "Enter your user name here",
                    label: "User Name",
                    controller: controller.usernameController,
                    focusNode: controller.usernameFocusNode,
                  ),
                  const SizedBox(height: 24),

                  // Password Input using TextEditingController
                  Obx(() => AppTextField(
                    hintText: "Enter your password",
                    label: "Password",
                    controller: controller.passwordController,
                    focusNode: controller.passwordFocusNode,
                    obscureText: !controller.isPasswordVisible.value,
                    suffixIcon: controller.isPasswordVisible.value
                        ? Icons.visibility
                        : Icons.visibility_off,
                    suffixIconOnTap: controller.togglePasswordVisibility,
                  )),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.019), // 2% of screen height

                  // Forget password
                  Align(
                    alignment: Alignment.centerRight,
                    child: GestureDetector(
                      onTap: controller.navigateToForgetPassword,
                      child: AppText(data: "Forget Password?", fontWeight: FontWeight.w400,
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.023),

                  // Login Button
                  AppButton(
                    buttonText: "Login",
                    onPressed: controller.login, // Trigger login method
                    borderRadius: 25,
                    buttonHeight: 48,
                  ),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.01),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Don't have an account? ",
                        style: TextStyle(color: Colors.white, fontSize: 14),
                      ),
                      GestureDetector(
                        onTap: () => Get.toNamed(AppRoutes.register),
                        child: const Text(
                          " Sing Up",
                          style: TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.04), // 4% of screen height
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}