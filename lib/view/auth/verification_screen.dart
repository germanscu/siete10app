// ignore_for_file: deprecated_member_use

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../config/images.dart';
import '../../config/textstyle.dart';
import '../../view/auth/pin_screen.dart';

class VerificationScreen extends StatefulWidget {
  const VerificationScreen({super.key});

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  @override
  void initState() {
    Timer(const Duration(seconds: 3), () {
      Get.to(const PinScreen(), transition: Transition.rightToLeft);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: Get.height,
        width: Get.width,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(DefaultImages.user),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: MediaQuery.of(context).padding.top + 15,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: SizedBox(
                      height: 14,
                      width: 16,
                      child: SvgPicture.asset(
                        DefaultImages.back,
                        fit: BoxFit.fill,
                        color: HexColor(AppTheme.whiteColorString!),
                      ),
                    ),
                  ),
                  Text(
                    "Face ID Verification",
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: HexColor(AppTheme.whiteColorString!),
                    ),
                  ),
                  Text(
                    "",
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.transparent,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                "Fit your face on the circle for Face ID\nVerification",
                style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: HexColor(AppTheme.whiteColorString!),
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 50),
              Container(
                height: Get.height / 2.4,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(DefaultImages.circle),
                  ),
                ),
              ),
              const Expanded(child: SizedBox()),
              Center(
                child: Text(
                  "100%",
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    fontSize: 52,
                    fontWeight: FontWeight.w500,
                    color: HexColor(AppTheme.whiteColorString!),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Center(
                child: Text(
                  "Verifying your face...",
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: HexColor(AppTheme.whiteColorString!),
                  ),
                ),
              ),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}
