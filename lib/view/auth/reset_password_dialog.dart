// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../config/textstyle.dart';
import '../../controller/splash_controller.dart';
import '../../widget/custom_button.dart';
import '../../widget/custom_textfiled.dart';

class ResetPasswordDialog extends StatefulWidget {
  const ResetPasswordDialog({super.key});

  @override
  State<ResetPasswordDialog> createState() => _ResetPasswordDialogState();
}

class _ResetPasswordDialogState extends State<ResetPasswordDialog> {
  final splashController = Get.put(SplashController());
  @override
  Widget build(BuildContext context) {
    return Container(
      height: Get.height / 1.5,
      width: Get.width,
      decoration: BoxDecoration(
        color: Theme.of(context).appBarTheme.backgroundColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20, top: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                height: 4,
                width: 100,
                decoration: BoxDecoration(
                  color: Theme.of(context).disabledColor.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                physics: const ClampingScrollPhysics(),
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 30),
                      Text(
                        "Reset Password",
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 15),
                      Text(
                        "Set  new password that different from\nprevious password for your account",
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Theme.of(context).dividerColor,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 30),
                      const CustomCircleTextField(
                        label: "Password",
                        hintText: "",
                      ),
                      const SizedBox(height: 15),
                      const CustomCircleTextField(
                        label: "Confirm Password",
                        hintText: "",
                      ),
                      const SizedBox(height: 50),
                      CustomButton(
                        text: "Continue",
                        onTap: () {
                          Get.back();
                        },
                        height: 64,
                        bg: HexColor(AppTheme.primaryColorString!),
                      ),
                      const SizedBox(height: 30),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
