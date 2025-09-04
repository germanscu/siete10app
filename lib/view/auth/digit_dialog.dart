// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';

import '../../config/textstyle.dart';
import '../../controller/splash_controller.dart';
import '../../view/auth/reset_password_dialog.dart';
import '../../widget/custom_button.dart';

class DigitDialog extends StatefulWidget {
  const DigitDialog({super.key});

  @override
  State<DigitDialog> createState() => _DigitDialogState();
}

class _DigitDialogState extends State<DigitDialog> {
  final splashController = Get.put(SplashController());
  @override
  Widget build(BuildContext context) {
    return Container(
      height: Get.height / 2,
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
                        "Enter 4 Digits Code ",
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 15),
                      Text(
                        "Enter the 4 digits number that you\nreceived on your email.",
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Theme.of(context).dividerColor,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 30),
                      Center(
                        child: Pinput(
                          length: 4,
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          defaultPinTheme: PinTheme(
                            textStyle: Theme.of(
                              context,
                            ).textTheme.bodyLarge!.copyWith(fontSize: 20),
                            height: 62,
                            width: 50,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: Theme.of(context).disabledColor,
                              ),
                            ),
                          ),
                        ),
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
                                (context) => const ResetPasswordDialog(),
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
