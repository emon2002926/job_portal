import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/widgets/text/app_text.dart';


class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2A2A2A),
      body: Stack(
        children: [
          // Main content
          SafeArea(
            child: Column(
              children: [
                // Header
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => Get.back(),
                        child: const Icon(
                          Icons.arrow_back_ios,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      AppText(
                        data: "Privacy Policy",
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ],
                  ),
                ),

                // Content
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 10),

                        // Introduction
                        AppText(
                          data: "This Privacy Policy explains how Bolt Scooters collects, uses, and protects your personal information when you use our services.",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),

                        const SizedBox(height: 24),

                        // Section 1: Information We Collect
                        AppText(
                          data: "1. Information We Collect",
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                        const SizedBox(height: 8),
                        AppText(
                          data: "We collect the following types of information:",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),
                        const SizedBox(height: 8),

                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              margin: const EdgeInsets.only(top: 6),
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: AppText(
                                data: "Personal information (name, email, phone number)",
                                fontSize: 14,
                                color: Colors.grey[300],
                                fontWeight: FontWeight.w400,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),

                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              margin: const EdgeInsets.only(top: 6),
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: AppText(
                                data: "Location data during rides",
                                fontSize: 14,
                                color: Colors.grey[300],
                                fontWeight: FontWeight.w400,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),

                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              margin: const EdgeInsets.only(top: 6),
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: AppText(
                                data: "Payment and billing information",
                                fontSize: 14,
                                color: Colors.grey[300],
                                fontWeight: FontWeight.w400,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),

                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              margin: const EdgeInsets.only(top: 6),
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: AppText(
                                data: "Usage data and ride history",
                                fontSize: 14,
                                color: Colors.grey[300],
                                fontWeight: FontWeight.w400,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        // Section 2: How We Use Your Information
                        AppText(
                          data: "2. How We Use Your Information",
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                        const SizedBox(height: 8),
                        AppText(
                          data: "Your information is used to:",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),
                        const SizedBox(height: 4),
                        AppText(
                          data: "• Provide and maintain our scooter services",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),
                        const SizedBox(height: 4),
                        AppText(
                          data: "• Process payments and manage your account",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),
                        const SizedBox(height: 4),
                        AppText(
                          data: "• Locate and track scooters for safety",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),
                        const SizedBox(height: 4),
                        AppText(
                          data: "• Improve our services and user experience",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),
                        const SizedBox(height: 4),
                        AppText(
                          data: "• Send important service notifications",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),

                        const SizedBox(height: 20),

                        // Section 3: Information Sharing
                        AppText(
                          data: "3. Information Sharing",
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                        const SizedBox(height: 8),
                        AppText(
                          data: "We may share your information with:",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),
                        const SizedBox(height: 4),
                        AppText(
                          data: "• Service providers who help us operate",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),
                        const SizedBox(height: 4),
                        AppText(
                          data: "• Law enforcement when legally required",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),
                        const SizedBox(height: 4),
                        AppText(
                          data: "• Emergency services during safety incidents",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),
                        const SizedBox(height: 8),
                        AppText(
                          data: "We do not sell your personal information to third parties.",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),

                        const SizedBox(height: 20),

                        // Section 4: Data Security
                        AppText(
                          data: "4. Data Security",
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                        const SizedBox(height: 8),
                        AppText(
                          data: "We implement appropriate security measures to protect your personal information, including:",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),
                        const SizedBox(height: 8),

                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              margin: const EdgeInsets.only(top: 6),
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: AppText(
                                data: "Encryption of sensitive data",
                                fontSize: 14,
                                color: Colors.grey[300],
                                fontWeight: FontWeight.w400,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),

                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              margin: const EdgeInsets.only(top: 6),
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: AppText(
                                data: "Secure payment processing",
                                fontSize: 14,
                                color: Colors.grey[300],
                                fontWeight: FontWeight.w400,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),

                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              margin: const EdgeInsets.only(top: 6),
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: AppText(
                                data: "Regular security audits and updates",
                                fontSize: 14,
                                color: Colors.grey[300],
                                fontWeight: FontWeight.w400,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        // Section 5: Your Rights
                        AppText(
                          data: "5. Your Rights",
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                        const SizedBox(height: 8),
                        AppText(
                          data: "You have the right to:",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),
                        const SizedBox(height: 4),
                        AppText(
                          data: "• Access your personal information",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),
                        const SizedBox(height: 4),
                        AppText(
                          data: "• Correct inaccurate information",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),
                        const SizedBox(height: 4),
                        AppText(
                          data: "• Delete your account and data",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),
                        const SizedBox(height: 4),
                        AppText(
                          data: "• Opt-out of marketing communications",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),

                        const SizedBox(height: 20),

                        // Section 6: Data Retention
                        AppText(
                          data: "6. Data Retention",
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                        const SizedBox(height: 8),
                        AppText(
                          data: "We retain your personal information for as long as necessary to provide our services and comply with legal obligations. Ride history and location data are typically kept for safety and billing purposes.",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),

                        const SizedBox(height: 20),

                        // Section 7: Contact Us
                        AppText(
                          data: "7. Contact Us",
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                        const SizedBox(height: 8),
                        AppText(
                          data: "If you have questions about this Privacy Policy or your personal information, please contact us at [Insert Contact Information].",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),

                        const SizedBox(height: 20),

                        // Section 8: Policy Updates
                        AppText(
                          data: "8. Policy Updates",
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                        const SizedBox(height: 8),
                        AppText(
                          data: "We may update this Privacy Policy from time to time. We will notify you of significant changes through the app or email.",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),

                        const SizedBox(height: 20),

                        // Last updated
                        AppText(
                          data: "Last updated: [Insert Date]",
                          fontSize: 12,
                          color: Colors.grey[400],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),

                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Right side dotted line decoration
          Positioned(
            right: 0,
            top: 0,
            bottom: 0,
            child: CustomPaint(
              painter: DottedLinePainter(),
              size: const Size(20, double.infinity),
            ),
          ),
        ],
      ),
    );
  }
}

// Custom painter for the dotted line decoration
class DottedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF4CAF50)
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    const double dotSpacing = 8.0;

    double currentY = 0;

    while (currentY < size.height) {
      canvas.drawCircle(
        Offset(10, currentY),
        1.5,
        paint,
      );
      currentY += dotSpacing;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}