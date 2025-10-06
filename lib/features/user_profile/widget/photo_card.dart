import 'package:flutter/material.dart';

import '../../../core/constants/app_assert_image.dart';

class PhotoCard extends StatelessWidget {
  const PhotoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return  Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.25),
        borderRadius: BorderRadius.circular(16),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Image.asset(
            AppAssertImage.instance.dallasImage, // use your own image
            height: 180,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Container(
            padding: const EdgeInsets.all(16),
            alignment: Alignment.center,
            child: const Text("Claim Reward", style: TextStyle(color: Colors.white,
                fontWeight: FontWeight.bold)),
          )
        ],
      ),
    );
  }
}
