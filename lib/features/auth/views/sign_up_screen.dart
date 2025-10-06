import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_assert_image.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/app_bar/build_app_bar.dart';
import '../../../core/widgets/buttons/app_button.dart';
import '../../../core/widgets/text/app_text.dart';
import '../../../core/widgets/text/text_field/AppTextFiled.dart';
import '../view_models/SignUpController.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final SingUpController signUpController = Get.put(SingUpController());

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: BuildAppBar(
        title: "Sign Up",
        iconColor: AppColors.instance.white50,
        titleColor: AppColors.instance.white50,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppAssertImage.instance.backgroundLoginImage),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(


          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  const SizedBox(height: 12),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.025),
                  AppTextField(
                    controller: signUpController.nameController,
                    hintText: "Full Name",
                    label: "Full Name",
                    focusNode: signUpController.nameFocusNode,
                  ),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.025),
                  AppTextField(
                    controller: signUpController.emailController,
                    hintText: "Email",
                    label: "Email",
                    focusNode: signUpController.emailFocusNode,
                  ),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.025),
                  AppTextField(
                    controller: signUpController.phoneController,
                    label: "Phone Number",
                    hintText: "Phone Number",
                    focusNode: signUpController.phoneFocusNode,
                  ),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.025),

                  Obx(() => AppTextField(
                    controller: signUpController.passwordController,
                    hintText: "Password",
                    label: "Password",
                    focusNode: signUpController.passwordFocusNode,
                    obscureText: !signUpController.isPasswordVisible.value,
                    suffixIcon: signUpController.isPasswordVisible.value
                        ? Icons.visibility
                        : Icons.visibility_off,
                    suffixIconOnTap: signUpController.togglePasswordVisibility,
                  )),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.025),

// Confirm Password Input with visibility toggle
                  Obx(() => AppTextField(
                    controller: signUpController.confirmPasswordController,
                    hintText: "Confirm password",
                    label: "Confirm password",
                    focusNode: signUpController.confirmPasswordFocusNode,
                    obscureText: !signUpController.isConfirmPasswordVisible.value,
                    suffixIcon: signUpController.isConfirmPasswordVisible.value
                        ? Icons.visibility
                        : Icons.visibility_off,
                    suffixIconOnTap: signUpController.toggleConfirmPasswordVisibility,
                  )),

                  SizedBox(height: MediaQuery.of(context).size.height * 0.035),
                  AppButton(
                    buttonText: "Register",
                    onPressed: signUpController.signUp,
                    borderRadius: 25,
                    buttonHeight: 48,
                  ),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.020),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AppText(
                        data: "Already have an account? ",
                        fontSize: 14,
                        color: AppColors.instance.white50,
                      ),
                      GestureDetector(
                        onTap: () {
                          Get.back();
                        },
                        child: AppText(
                          data: "Sign In",
                          color: AppColors.instance.white50,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
