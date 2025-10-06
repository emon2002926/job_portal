import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../constants/app_assert_image.dart';



class CustomBottomNavigationBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTabSelected;

  const CustomBottomNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onTabSelected,
  });

  @override
  Widget build(BuildContext context) {
    final appAssertImage = AppAssertImage.instance;
    final items = [
      {'icon': appAssertImage.googleLogo, 'label': 'Home'},
      // {'icon': appAssertImage.spaIcon, 'label': 'Spa'},
      // {'icon': appAssertImage.physio, 'label': 'Physio'},
      {'icon': appAssertImage.appleLogo, 'label': 'Shopping List'},
      {'icon': appAssertImage.googleLogo, 'label': 'Shopping List'},
      {'icon': appAssertImage.appleLogo, 'label': 'Settings'},
    ];

    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(items.length, (index) {
            final item = items[index];
            final isSelected = currentIndex == index;

            return GestureDetector(
              onTap: () => onTabSelected(index),
              behavior: HitTestBehavior.opaque,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 6),

                  Image.asset(
                    item['icon'] as String,
                    width: 22,
                    height: 22,
                    color: isSelected ? Colors.blue : Color(0xffA9ADA5),
                    // Optional: Use ColorBlendMode if you want to apply color tinting
                    colorBlendMode: BlendMode.srcIn,
                  ),
                  const SizedBox(height: 12),
                  // Text(
                  //   item['label'] as String,
                  //   style: TextStyle(
                  //     fontSize: 11,
                  //     color: isSelected ? Colors.blue : Color(0xffA9ADA5),
                  //   ),
                  // ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}
