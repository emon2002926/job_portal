import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/app_bar/build_app_bar.dart';
import '../../../core/widgets/buttons/app_button.dart';
import '../../../core/widgets/text/app_text.dart';
import '../view_models/otp_verification_controller.dart';


class OtpVerificationPage extends StatelessWidget {
  const OtpVerificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OtpVerificationController());
    final args = Get.arguments as Map<String, dynamic>?;
    final email = args?['email'] ?? ""; // 👈 get email from previous screen
    final mediaQuery = MediaQuery.of(context);
    final height = mediaQuery.size.height;
    final width = mediaQuery.size.width;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: BuildAppBar(
        title: "Verify Email",
        iconColor: AppColors.instance.white50,
        titleColor: AppColors.instance.white50,
      ),
      backgroundColor: AppColors.instance.appBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: width * 0.06),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: height * 0.9),
            child: IntrinsicHeight(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: height * 0.1),

                  // Title
                  AppText(
                    data: 'Check your email',
                    fontSize: width * 0.05,
                    fontWeight: FontWeight.bold,
                    color: AppColors.instance.white50,
                  ),
                  SizedBox(height: height * 0.015),

                  // Subtitle with dynamic email
                  AppText(
                    data:
                    'We sent a reset code to $email\nPlease enter the 6 digit code.',
                    fontSize: width * 0.035,
                    color: AppColors.instance.white50,
                    textAlign: TextAlign.center,
                    height: 1.4,
                    fontWeight: FontWeight.w500,
                  ),
                  SizedBox(height: height * 0.04),

                  // OTP Fields
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(6, (index) {
                      return SizedBox(
                        width: width * 0.11,
                        child: TextField(
                          controller: controller.otpControllers[index],
                          focusNode: controller.focusNodes[index],
                          onChanged: (value) =>
                              controller.onOtpChanged(value, index),
                          keyboardType: TextInputType.number,
                          textAlign: TextAlign.center,
                          maxLength: 1,
                          decoration: InputDecoration(
                            counterText: '',
                            filled: true,
                            fillColor: Colors.white,
                            contentPadding: EdgeInsets.all(width * 0.02),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(color: Colors.grey),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                color: AppColors.instance.dark400,
                                width: 2,
                              ),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(color: Colors.red),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide:
                              const BorderSide(color: Colors.red, width: 2),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                  SizedBox(height: height * 0.015),

                  // Resend Link
                  Align(
                    alignment: Alignment.centerRight,
                    child: GestureDetector(
                      onTap: () => controller.resendOtp(email),
                      child: AppText(
                        data: 'Resend OTP',
                        fontSize: width * 0.035,
                        fontWeight: FontWeight.bold,
                        color: AppColors.instance.white50,
                      ),
                    ),
                  ),
                  SizedBox(height: height * 0.06),

                  // Verify Button with loading state
                  Obx(() => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: AppButton(
                      buttonText: controller.isLoading.value
                          ? "Verifying..."
                          : "Verify Code",
                      onPressed: controller.isLoading.value
                          ? null
                          : () => controller.verifyCode(email),
                      borderRadius: 25,
                      buttonHeight: 48,
                    ),
                  )),
                  SizedBox(height: height * 0.03),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
