import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/widgets/text/app_text.dart';
class TermsAndConditionsScreen extends StatelessWidget {
  const TermsAndConditionsScreen({super.key});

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
                        data: "Terms & Conditions",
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
                          data: "These Terms and Conditions govern your use of Bolt Scooters services. By using our app and scooters, you agree to these terms.",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),

                        const SizedBox(height: 24),

                        // Section 1: Acceptance of Terms
                        AppText(
                          data: "1. Acceptance of Terms",
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                        const SizedBox(height: 8),
                        AppText(
                          data: "By accessing and using Bolt Scooters services, you accept and agree to be bound by these Terms and Conditions. If you do not agree to these terms, please do not use our services.",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),

                        const SizedBox(height: 20),

                        // Section 2: Eligibility
                        AppText(
                          data: "2. Eligibility",
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                        const SizedBox(height: 8),
                        AppText(
                          data: "To use our services, you must be:",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),
                        const SizedBox(height: 4),
                        AppText(
                          data: "• At least 18 years old",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),
                        const SizedBox(height: 4),
                        AppText(
                          data: "• Possess a valid driver's license",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),
                        const SizedBox(height: 4),
                        AppText(
                          data: "• Physically capable of operating a scooter safely",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),

                        const SizedBox(height: 20),

                        // Section 3: Service Usage
                        AppText(
                          data: "3. Service Usage",
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                        const SizedBox(height: 8),
                        AppText(
                          data: "When using our scooters, you agree to:",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),
                        const SizedBox(height: 4),
                        AppText(
                          data: "• Follow all traffic laws and regulations",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),
                        const SizedBox(height: 4),
                        AppText(
                          data: "• Wear appropriate safety equipment",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),
                        const SizedBox(height: 4),
                        AppText(
                          data: "• Park scooters in designated areas only",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),
                        const SizedBox(height: 4),
                        AppText(
                          data: "• Not use scooters under the influence",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),

                        const SizedBox(height: 20),

                        // Section 4: Payment and Fees
                        AppText(
                          data: "4. Payment and Fees",
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                        const SizedBox(height: 8),
                        AppText(
                          data: "Rental fees are charged based on usage time and distance. Additional charges may apply for:",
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
                                data: "Improper parking or leaving outside service area",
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
                                data: "Damage to scooter due to misuse",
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
                                data: "Lost or stolen scooter replacement costs",
                                fontSize: 14,
                                color: Colors.grey[300],
                                fontWeight: FontWeight.w400,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        // Section 5: Liability
                        AppText(
                          data: "5. Liability and Responsibility",
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                        const SizedBox(height: 8),
                        AppText(
                          data: "You assume full responsibility for your safety and the safety of others while using our scooters. Bolt Scooters is not liable for accidents, injuries, or damages resulting from scooter use.",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),

                        const SizedBox(height: 20),

                        // Section 6: Privacy
                        AppText(
                          data: "6. Privacy Policy",
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                        const SizedBox(height: 8),
                        AppText(
                          data: "Your privacy is important to us. Please review our Privacy Policy to understand how we collect, use, and protect your personal information.",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),

                        const SizedBox(height: 20),

                        // Section 7: Termination
                        AppText(
                          data: "7. Account Termination",
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                        const SizedBox(height: 8),
                        AppText(
                          data: "We reserve the right to suspend or terminate your account for violations of these terms, illegal activities, or safety concerns.",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),

                        const SizedBox(height: 20),

                        // Section 8: Changes to Terms
                        AppText(
                          data: "8. Changes to Terms",
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                        const SizedBox(height: 8),
                        AppText(
                          data: "We may update these Terms and Conditions from time to time. Continued use of our services constitutes acceptance of any changes.",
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