import 'package:flutter/material.dart';


class AppButton extends StatelessWidget {
  final String buttonText;
  final VoidCallback? onPressed; // 👈 now nullable
  final Color? backgroundColor;
  final Color? textColor;
  final double? borderRadius;
  final double? fontSize;
  final double? elevation;
  final double? buttonHeight;
  final double? buttonWidth;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final FontWeight? fontWeight;
  final bool isLoading;

  const AppButton({
    super.key,
    required this.buttonText,
    this.onPressed, // 👈 not required anymore
    this.backgroundColor,
    this.textColor,
    this.borderRadius,
    this.fontSize,
    this.elevation,
    this.buttonHeight,
    this.buttonWidth,
    this.prefixIcon,
    this.suffixIcon,
    this.fontWeight,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final double radius = borderRadius ?? 24;

    return SizedBox(
      width: buttonWidth ?? double.infinity,
      height: buttonHeight ?? 48,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed, // 👈 disable when loading
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? const Color(0xFF69BE28),
          foregroundColor: textColor ?? Colors.white,
          elevation: elevation ?? 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius),
          ),
        ),
        child: isLoading
            ? const SizedBox(
          width: 24,
          height: 24,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            valueColor: AlwaysStoppedAnimation(Colors.white),
          ),
        )
            : Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (prefixIcon != null) ...[
              Icon(
                prefixIcon,
                color: textColor ?? Colors.white,
                size: fontSize ?? 24,
              ),
              const SizedBox(width: 8),
            ],
            Text(
              buttonText,
              style: TextStyle(
                color: textColor ?? Colors.white,
                fontSize: fontSize ?? 16,
                fontWeight: fontWeight ?? FontWeight.w600,
              ),
            ),
            if (suffixIcon != null) ...[
              const SizedBox(width: 8),
              Icon(
                suffixIcon,
                color: textColor ?? Colors.white,
                size: fontSize ?? 24,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
