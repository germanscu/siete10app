// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../config/images.dart';
import '../../config/textstyle.dart';
import '../../view/auth/success_screen.dart';
import '../../widget/custom_button.dart';
import '../../widget/custom_textfiled.dart';

class ConfirmCardScreen extends StatefulWidget {
  const ConfirmCardScreen({super.key});

  @override
  State<ConfirmCardScreen> createState() => _ConfirmCardScreenState();
}

class _ConfirmCardScreenState extends State<ConfirmCardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: Get.height,
        width: Get.width,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(DefaultImages.curve),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.only(
            top: MediaQuery.of(context).padding.top + 15,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20),
                child: Row(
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
                          color: HexColor(AppTheme.whiteColorString!),
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                    Text(
                      "Confirm Card",
                      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                        color: HexColor(AppTheme.whiteColorString!),
                      ),
                    ),
                    SizedBox(
                      height: 14,
                      width: 16,
                      child: SvgPicture.asset(
                        DefaultImages.back,
                        color: Colors.transparent,
                        fit: BoxFit.fill,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20),
                child: Text(
                  "Scan completed, now\nverify your data",
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                    color: HexColor(AppTheme.whiteColorString!),
                    height: 1.6,
                  ),
                ),
              ),
              const SizedBox(height: 30),
              Expanded(
                child: Container(
                  width: Get.width,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                    color: Theme.of(context).appBarTheme.backgroundColor,
                    boxShadow: [
                      BoxShadow(
                        color: Theme.of(
                          context,
                        ).textTheme.bodyLarge!.color!.withOpacity(0.02),
                        spreadRadius: 1.5,
                        blurRadius: 0.1,
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 20, right: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: ListView(
                            physics: const ClampingScrollPhysics(),
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    height: 200,
                                    width: Get.width,
                                    decoration: const BoxDecoration(
                                      image: DecorationImage(
                                        image: AssetImage(DefaultImages.t5),
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  Text(
                                    "Cardholder Name",
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodyLarge!.copyWith(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400,
                                      color: Theme.of(context).dividerColor,
                                    ),
                                  ),
                                  UnderlineTextField(
                                    text: "Enter Cardholder Name",
                                    controller: TextEditingController(
                                      text: "Bianca Cooper",
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  Text(
                                    "Card number",
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodyLarge!.copyWith(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400,
                                      color: Theme.of(context).dividerColor,
                                    ),
                                  ),
                                  UnderlineTextField(
                                    text: "Enter Card number",
                                    controller: TextEditingController(
                                      text: "1956 7561 3716 2356",
                                    ),
                                    sufix: Container(
                                      height: 25,
                                      width: 40,
                                      decoration: const BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage(DefaultImages.card),
                                        ),
                                      ),
                                    ),
                                    contentPadding: const EdgeInsets.only(
                                      top: 15,
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Expiry date",
                                              style: Theme.of(
                                                context,
                                              ).textTheme.bodyLarge!.copyWith(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w400,
                                                color:
                                                    Theme.of(
                                                      context,
                                                    ).dividerColor,
                                              ),
                                            ),
                                            UnderlineTextField(
                                              text: "MM/YY",
                                              controller: TextEditingController(
                                                text: "11/24",
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 20),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "3-digit CVV",
                                              style: Theme.of(
                                                context,
                                              ).textTheme.bodyLarge!.copyWith(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w400,
                                                color:
                                                    Theme.of(
                                                      context,
                                                    ).dividerColor,
                                              ),
                                            ),
                                            UnderlineTextField(
                                              text: "Enter CVV",
                                              controller: TextEditingController(
                                                text: "531",
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 20),
                                ],
                              ),
                            ],
                          ),
                        ),
                        CustomButton(
                          text: "Continue",
                          onTap: () {
                            Get.to(
                              const SuccessScreen(text: "Add Card Success"),
                              transition: Transition.rightToLeft,
                            );
                          },
                          height: 64,
                          bg: HexColor(AppTheme.primaryColorString!),
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
