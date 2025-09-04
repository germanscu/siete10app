// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../config/images.dart';
import '../../config/textstyle.dart';
import '../../view/auth/verification_screen.dart';
import '../../widget/custom_button.dart';

class FaceScreen extends StatefulWidget {
  const FaceScreen({super.key});

  @override
  State<FaceScreen> createState() => _FaceScreenState();
}

class _FaceScreenState extends State<FaceScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HexColor(AppTheme.primaryColorString!),
      body: Padding(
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
                  "Face ID",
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
            const SizedBox(height: 30),
            Text(
              "Fit your face on the circle for\nFace ID Verification",
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: HexColor(AppTheme.whiteColorString!),
                height: 1.4,
              ),
            ),
            const SizedBox(height: 50),
            Container(
              height: Get.height / 3,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(DefaultImages.scanner),
                ),
              ),
            ),
            const Expanded(child: SizedBox()),
            CustomButton(
              text: "Add Face ID",
              onTap: () {
                Get.to(
                  const VerificationScreen(),
                  transition: Transition.rightToLeft,
                );
              },
              height: 64,
            ),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}
