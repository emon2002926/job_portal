import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/widgets/text/app_text.dart';


class HelpAndSupportScreen extends StatelessWidget {
  const HelpAndSupportScreen({super.key});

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
                        data: "Help and Support",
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
                          data: "We're here to make your scooter rental experience smooth and safe. If you need assistance, check below for common issues and how to get help.",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),

                        const SizedBox(height: 24),

                        // Section 1: In-App Support
                        AppText(
                          data: "1. In-App Support",
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                        const SizedBox(height: 8),
                        AppText(
                          data: "Go to the Help or Support section in the app menu. Or",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),
                        const SizedBox(height: 4),
                        AppText(
                          data: "• Report a problem with a ride or scooter",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),
                        const SizedBox(height: 4),
                        AppText(
                          data: "• View FAQs and troubleshooting guides",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),
                        const SizedBox(height: 4),
                        AppText(
                          data: "• Contact customer support",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),

                        const SizedBox(height: 20),

                        // Section 2: Common Issues
                        AppText(
                          data: "2. Common Issues We Can Help With",
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                        const SizedBox(height: 8),
                        AppText(
                          data: "• Trouble unlocking or ending a ride",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),
                        const SizedBox(height: 4),
                        AppText(
                          data: "• Incorrect charges or payment issues",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),
                        const SizedBox(height: 4),
                        AppText(
                          data: "• Lost or stolen scooters",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),
                        const SizedBox(height: 4),
                        AppText(
                          data: "• App bugs or crashes",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),
                        const SizedBox(height: 4),
                        AppText(
                          data: "• Safety concerns or reporting scooter damage",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),

                        const SizedBox(height: 20),

                        // Section 3: Contact Us
                        AppText(
                          data: "3. Contact Us",
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                        const SizedBox(height: 8),
                        AppText(
                          data: "If you need further help, contact our support team:",
                          fontSize: 14,
                          color: Colors.grey[300],
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),
                        const SizedBox(height: 8),

                        // Contact methods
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
                                data: "Email: [Insert Support Email]",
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
                                data: "Phone (if applicable): [Insert Phone Number]",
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
                                data: "Hours: [Insert Support Hours, e.g., 9AM - 6PM, Mon-Fri]",
                                fontSize: 14,
                                color: Colors.grey[300],
                                fontWeight: FontWeight.w400,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        // Section 4: Emergency Situations
                        AppText(
                          data: "4. Emergency Situations",
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                        const SizedBox(height: 8),
                        AppText(
                          data: "If you are involved in an accident or emergency while using a scooter, contact local emergency services immediately. After that, report the incident to us through the app or email.",
                          fontSize: 14,
                          color: Colors.grey[300],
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