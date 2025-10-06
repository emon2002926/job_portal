import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../../../routes/app_routes.dart';
import '../../constants/app_assert_image.dart';
import '../text/app_text.dart';
class BuildSliverAppBar extends StatelessWidget {
  final bool showBackButton;
  final bool showProfileIcon;
  final String? title;

  const BuildSliverAppBar({
    super.key,
    this.showBackButton = false,
    this.showProfileIcon = true, this.title,
  });

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      backgroundColor: Colors.transparent,
      floating: true,
      snap: true,
      pinned: false,
      elevation: 0,
      leading: showBackButton
          ? Padding(
        padding: const EdgeInsets.only(top: 20), // aligns with title
        child: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
      )
          : null,
      title:  Padding(
        padding: EdgeInsets.only(top: 28),
        child: AppText(
          data: title ?? "Hello astro8!",
          color: Colors.white,
          fontSize: 28,
        ),
      ),
      actions: showProfileIcon
          ? [
        Padding(
          padding: const EdgeInsets.only(top: 12.0, right: 16),
          child: GestureDetector(
            onTap: () => Get.toNamed(AppRoutes.profile),
            child: SizedBox(
              width: 100,
              height: 100,
              child: Image.asset(
                AppAssertImage.instance.profile,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
      ] : null,
    );
  }
}
