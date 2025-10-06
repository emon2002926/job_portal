import 'package:flutter/material.dart';
import '../../../core/constants/app_assert_image.dart';
import '../../../core/constants/storage_service.dart';
import '../../../core/widgets/dialog/safety_alert_dialog.dart';
import '../../../core/widgets/text/app_text.dart';
import '../../../routes/app_routes.dart';
import 'package:get/get.dart';


class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2A2A2A),

      body: Stack(
        children: [
          // Background image
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppAssertImage.instance.backgroundImage),
                fit: BoxFit.cover,
              ),
            ),
          ),
          // Main content
          SingleChildScrollView(
            child: Container(
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 20,
                bottom: 20,
                left: 20,
                right: 20,
              ),
              child: Column(
                children: [
                  // Header with logo and email
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
                    child: Column(
                      children: [
                        // Logo
                        Stack(
                          children: [
                            Container(
                              width: 120,
                              height: 120,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 3,
                                ),
                              ),
                              child: ClipOval(
                                child: Image.asset(
                                  AppAssertImage.instance.profile, // Replace with your actual image path
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) => Container(
                                    color: Colors.grey[300],
                                    child: const Icon(
                                      Icons.person,
                                      size: 50,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ),

                          ],
                        ),
                        const SizedBox(height: 10),
                        // Email
                        AppText(
                          data: "emon123@gmail.com",
                          fontSize: 18,
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ],
                    ),
                  ),

                  // Menu Items
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFF404040),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildMenuItem(
                          icon: Icons.person_outline,
                          title: "My Account",
                          onTap: () {
                            Get.toNamed(AppRoutes.myAccount);
                          },
                        ),
                        const SizedBox(height: 8),

                        _buildMenuItemWithSwitch(
                          icon: Icons.notifications_outlined,
                          title: "Notifications",
                          value: true,
                          onChanged: (value) {},
                        ),
                        const SizedBox(height: 8),

                        _buildMenuItem(
                          icon: Icons.help_outline,
                          title: "Help & Support",
                          onTap: () {
                            Get.toNamed(AppRoutes.helpAndSupport);
                          },
                        ),
                        const SizedBox(height: 8),

                        _buildMenuItem(
                          icon: Icons.privacy_tip_outlined,
                          title: "Privacy Policy",
                          onTap: () {
                            Get.toNamed(AppRoutes.privacyPolicy);
                          },
                        ),
                        const SizedBox(height: 8),

                        _buildMenuItem(
                          icon: Icons.description_outlined,
                          title: "Terms & Conditions",
                          onTap: () {
                            Get.toNamed(AppRoutes.termsAndConditions);
                          },
                        ),
                        const SizedBox(height: 8),

                        _buildMenuItem(
                          icon: Icons.info_outline,
                          title: "About Bolt Scooters",
                          onTap: () {
                            Get.toNamed(AppRoutes.aboutUs);
                          },
                        ),
                        const SizedBox(height: 8),

                        // Log out button
                        _buildMenuItem(
                          icon: Icons.logout,
                          title: "Log out",
                          onTap: () {
                            CustomSafetyDialog.showWithCustomization(
                              title: "Log out",
                              message: "Are you sure you want to log out?",
                              firstButtonText: "Confirm",
                              secondButtonText: "Cancel",
                              onFirstButtonPressed: ()async{
                                await StorageService.logout();
                                Get.offAllNamed(AppRoutes.login);
                              },
                              onSecondButtonPressed: () {
                                Navigator.pop(context);
                              }
                            );
                          },
                          isLogout: true,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),

        ],
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool isLogout = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 16),
        child: Row(
          children: [
            Icon(
              icon,
              color: isLogout ? Colors.red : const Color(0xFF4CAF50),
              size: 22,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: AppText(
                data: title,
                fontSize: 16,
                color: isLogout ? Colors.red : Colors.white,
                fontWeight: FontWeight.w400,
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: isLogout ? Colors.red : Colors.grey[400],
              size: 22,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItemWithSwitch({
    required IconData icon,
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 16),
      child: Row(
        children: [
          Icon(
            icon,
            color: const Color(0xFF4CAF50),
            size: 22,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: AppText(
              data: title,
              fontSize: 16,
              color: Colors.white,
              fontWeight: FontWeight.w400,
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: Colors.white,
            activeTrackColor: const Color(0xFF4CAF50),
            inactiveThumbColor: Colors.grey[300],
            inactiveTrackColor: Colors.grey[600],
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        ],
      ),
    );
  }
}

