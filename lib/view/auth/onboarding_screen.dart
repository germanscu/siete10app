// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../config/images.dart';
import '../../config/textstyle.dart';
import '../../controller/splash_controller.dart';
import '../../view/auth/login_screen.dart';
import '../../widget/custom_button.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  final splashController = Get.put(SplashController());
  @override
  void initState() {
    splashController.onBoard.value = 0;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Container(
            height: Get.height,
            width: Get.width,
            color: HexColor(AppTheme.primaryColorString!),
            child: Stack(
              children: [
                Center(
                  child: Padding(
                    padding: EdgeInsets.only(top: Get.height / 9),
                    child: Container(
                      height: Get.height,
                      width: Get.width - 50,
                      decoration: BoxDecoration(
                        color: HexColor('#516DF2'),
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(180),
                          topRight: Radius.circular(180),
                        ),
                      ),
                    ),
                  ),
                ),
                Obx(
                  () => Image.asset(
                    splashController.onBoard.value == 0
                        ? DefaultImages.o1
                        : splashController.onBoard.value == 1
                        ? DefaultImages.o2
                        : DefaultImages.o3,
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: Get.height / 2.6,
            width: Get.width,
            decoration: BoxDecoration(
              color: Theme.of(context).appBarTheme.backgroundColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(45),
                topRight: Radius.circular(45),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.only(top: 20, bottom: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Manage and Track\nYour Wallet Easily",
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      fontSize: 26,
                      height: 1.4,
                      fontWeight: FontWeight.w700,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    "Walley makes you easier Manage and\nset up your personal finances ",
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      fontSize: 16,
                      height: 1.4,
                      fontWeight: FontWeight.w500,
                      color: Theme.of(context).disabledColor,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Obx(
                    () => Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          radius: 5,
                          backgroundColor:
                              splashController.onBoard.value == 0
                                  ? HexColor(AppTheme.secondaryColorString!)
                                  : Theme.of(
                                    context,
                                  ).disabledColor.withOpacity(0.5),
                        ),
                        const SizedBox(width: 6),
                        CircleAvatar(
                          radius: 5,
                          backgroundColor:
                              splashController.onBoard.value == 1
                                  ? HexColor(AppTheme.secondaryColorString!)
                                  : Theme.of(
                                    context,
                                  ).disabledColor.withOpacity(0.5),
                        ),
                        const SizedBox(width: 6),
                        CircleAvatar(
                          radius: 5,
                          backgroundColor:
                              splashController.onBoard.value == 2 ||
                                      splashController.onBoard.value == 3
                                  ? HexColor(AppTheme.secondaryColorString!)
                                  : Theme.of(
                                    context,
                                  ).disabledColor.withOpacity(0.5),
                        ),
                      ],
                    ),
                  ),
                  CustomButton(
                    text: "Next",
                    onTap: () {
                      splashController.onBoard.value =
                          splashController.onBoard.value + 1;
                      if (splashController.onBoard.value == 3) {
                        Get.off(
                          const LoginScreen(),
                          transition: Transition.rightToLeft,
                        );
                      }
                    },
                    width: Get.width / 1.5,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
