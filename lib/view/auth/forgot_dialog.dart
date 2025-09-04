// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../config/textstyle.dart';
import '../../controller/splash_controller.dart';
import '../../view/auth/digit_dialog.dart';
import '../../widget/custom_button.dart';
import '../../widget/custom_textfiled.dart';

class ForgotDialog extends StatefulWidget {
  const ForgotDialog({super.key});

  @override
  State<ForgotDialog> createState() => _ForgotDialogState();
}

class _ForgotDialogState extends State<ForgotDialog> {
  final splashController = Get.put(SplashController());
  @override
  Widget build(BuildContext context) {
    return Container(
      height: Get.height / 1.8,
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
                        "Forgot Password",
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 15),
                      Text(
                        "Enter your email so we can send you a\ncode for the verification proccess",
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Theme.of(context).dividerColor,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 30),
                      const CustomCircleTextField(
                        label: "E-mail",
                        hintText: "",
                      ),
                      const SizedBox(height: 50),
                      CustomButton(
                        text: "Continue",
                        onTap: () {
                          Get.back();
                          splashController.scaffoldKey.currentState!
                              .showBottomSheet(
                                backgroundColor:
                                    Theme.of(
                                      context,
                                    ).appBarTheme.backgroundColor,
                                shape: const RoundedRectangleBorder(
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(30),
                                    topRight: Radius.circular(30),
                                  ),
                                ),
                                elevation: 6,
                                (context) => const DigitDialog(),
                              );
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
