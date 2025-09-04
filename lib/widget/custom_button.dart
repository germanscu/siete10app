// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../config/textstyle.dart';

class CustomButton extends StatelessWidget {
  final Color? bg;
  final String text;
  final Color? textColor;
  final VoidCallback onTap;
  final Color? borderColor;
  final double? height;
  final double? width;
  final double? fontSize;
  final BorderRadiusGeometry? radius;
  const CustomButton({
    super.key,
    this.bg,
    required this.text,
    this.textColor,
    required this.onTap,
    this.borderColor,
    this.height,
    this.width,
    this.fontSize,
    this.radius,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onTap();
      },
      child: Container(
        height: height ?? 81,
        width: width ?? Get.width,
        decoration: BoxDecoration(
          borderRadius: radius ?? BorderRadius.circular(99),
          color: bg ?? HexColor(AppTheme.secondaryColorString!),
          border: Border.all(color: borderColor ?? Colors.transparent),
        ),
        child: Center(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
              fontWeight: FontWeight.w700,
              fontSize: fontSize ?? 16,
              color: textColor ?? Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
