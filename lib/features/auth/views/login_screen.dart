import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_assert_image.dart';
import '../../../core/widgets/buttons/app_button.dart';
import '../../../core/widgets/buttons/social_login_buttons.dart';
import '../../../routes/app_routes.dart';
import '../view_models/login_controller.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  final controller = Get.put(LoginController()); // Binding the controller

  @override
  Widget build(BuildContext context) {
    // Check if device is in landscape orientation
    bool isLandscape = MediaQuery.of(context).orientation == Orientation.landscape;

    return Scaffold(
      extendBodyBehindAppBar: true,
      // appBar: BuildAppBar(showBackButton: false,),

      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              AppAssertImage.instance.backgroundLoginImage,
              fit: BoxFit.cover,
              filterQuality: FilterQuality.low,
            ),
          ),

          SafeArea(
            child: Padding(
                padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.10),
                child: SingleChildScrollView(
                    physics: isLandscape
                        ? const AlwaysScrollableScrollPhysics() // Enable scroll in landscape
                        : const NeverScrollableScrollPhysics(), // Disable scroll in portrait
                    child: _buildLoginContent(context)
                )
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoginContent(BuildContext context) {
    bool isLandscape = MediaQuery.of(context).orientation == Orientation.landscape;

    return ConstrainedBox(
      constraints: BoxConstraints(
        minHeight: isLandscape
            ? 0 // Allow content to be smaller than screen height in landscape
            : MediaQuery.of(context).size.height, // Full height in portrait
      ),
      child: IntrinsicHeight(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: MediaQuery.of(context).size.height * (isLandscape ? 0.05 : 0.10)),
            SizedBox(
                height: MediaQuery.of(context).size.height * (isLandscape ? 0.25 : 0.40),
                child: Image.asset(AppAssertImage.instance.appLogo)
            ),
            SizedBox(height: MediaQuery.of(context).size.height * (isLandscape ? 0.04 : 0.08)),
            const SizedBox(height: 8),

            // Login Button
            AppButton(
              buttonText: "Login",
              onPressed: controller.navigateToSingInPage, // Trigger login method
              borderRadius: 25,
              buttonHeight: 48,
            ),
            const SizedBox(height: 24),
            // Divider with text
            const Row(
              children: [
                Expanded(child: Divider(color: Colors.white)),
                Padding(padding: EdgeInsets.symmetric(horizontal: 8.0),
                  child: Text("or", style: TextStyle(color: Colors.white)),
                ),
                Expanded(child: Divider(color: Colors.white)),
              ],
            ),
            const SizedBox(height: 24),

            // Social Login Buttons
            SocialLoginButtons(title: "Continue with Google", onPressed: () {}, iconPath: AppAssertImage.instance.googleLogo),
            const SizedBox(height: 16),
            SocialLoginButtons(title: "Continue with Apple", onPressed: () {}, iconPath: AppAssertImage.instance.appleLogo),
            const SizedBox(height: 24),

            // Register Link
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
                    "Register Now",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                ),
              ],
            ),
            // const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

