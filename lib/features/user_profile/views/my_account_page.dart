import 'package:flutter/material.dart';

import '../../../core/constants/app_assert_image.dart';
import '../../../core/widgets/text/app_text.dart';

class MyProfilePage extends StatelessWidget {
  const MyProfilePage({Key? key}) : super(key: key);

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
                        Container(
                          width: 90,
                          height: 90,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFF4CAF50),
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              // Battery outline
                              Container(
                                width: 35,
                                height: 50,
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.grey[300]!, width: 3),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                              // Battery top
                              Positioned(
                                top: 15,
                                child: Container(
                                  width: 12,
                                  height: 4,
                                  decoration: BoxDecoration(
                                    color: Colors.grey[300],
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                ),
                              ),
                              // Battery fill
                              Positioned(
                                bottom: 22,
                                child: Container(
                                  width: 25,
                                  height: 20,
                                  decoration: BoxDecoration(
                                    color: Colors.yellow[600],
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                        // Email
                        AppText(
                          data: "emon123@gmail.com",
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w400,
                        ),
                      ],
                    ),
                  ),

                  // Menu Items
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFF404040),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildMenuItem(
                          title: "Iman Emon",
                          onTap: () {
                            // Get.toNamed(AppRoutes.myAccount);
                          },
                        ),
                        const SizedBox(height: 8),

                        _buildMenuItem(
                          title: "01881492164",
                          onTap: () {
                          },
                        ),
                        const SizedBox(height: 8),

                        _buildMenuItem(
                          title: "emon123@gmail.com",
                          onTap: () {
                          },
                        ),
                        const SizedBox(height: 8),

                        _buildMenuItem(
                          title: "User ID",
                          onTap: () {
                          },
                        ),
                        const SizedBox(height: 8),

                        _buildMenuItem(
                          title: "Password",
                          onTap: () {},
                        ),
                        const SizedBox(height: 8),

                        _buildMenuItem(
                          title: "Remember This Device",
                          onTap: () {},
                        ),
                        // Log out button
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
     IconData? icon,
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
              Icons.chevron_right?? null,
              color: isLogout ? Colors.red : Colors.grey[400],
              size: 22,
            ),
          ],
        ),
      ),
    );
  }



}