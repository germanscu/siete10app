// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../config/images.dart';
import '../../config/textstyle.dart';
import '../../view/auth/success_screen.dart';
import '../../widget/custom_button.dart';

class TopupDetailScreen extends StatefulWidget {
  const TopupDetailScreen({super.key});

  @override
  State<TopupDetailScreen> createState() => _TopupDetailScreenState();
}

class _TopupDetailScreenState extends State<TopupDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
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
                      color: Theme.of(context).dividerColor,
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
                Text(
                  "Top Up",
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(
                  height: 14,
                  width: 16,
                  child: SvgPicture.asset(
                    DefaultImages.back,
                    fit: BoxFit.fill,
                    color: Colors.transparent,
                  ),
                ),
              ],
            ),
            Expanded(
              child: ListView(
                physics: const ClampingScrollPhysics(),
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),
                      Column(
                        children: [
                          for (var i = 0; i < 2; i++)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 30),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    i == 0 ? "Selected Card" : "Selected Bank",
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodyMedium!.copyWith(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 18,
                                    ),
                                  ),
                                  const SizedBox(height: 15),
                                  Container(
                                    height: 66,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      color:
                                          AppTheme.isLightTheme == true
                                              ? HexColor('#EFF3F8')
                                              : HexColor('#23252E'),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Theme.of(context)
                                              .textTheme
                                              .bodyLarge!
                                              .color!
                                              .withOpacity(0.02),
                                          spreadRadius: 1.5,
                                          blurRadius: 0.1,
                                        ),
                                      ],
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.only(
                                        left: 14,
                                        right: 14,
                                      ),
                                      child: Row(
                                        children: [
                                          Container(
                                            height: 46.82,
                                            width: 70,
                                            decoration: BoxDecoration(
                                              image: DecorationImage(
                                                image: AssetImage(
                                                  i == 0
                                                      ? DefaultImages.h6
                                                      : DefaultImages.card,
                                                ),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 14),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  "Citi Bank Visa Card",
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodyMedium!
                                                      .copyWith(
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontSize: 14,
                                                      ),
                                                ),
                                                i == 0
                                                    ? Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                            top: 8,
                                                          ),
                                                      child: Text(
                                                        "258 250 4649",
                                                        style: Theme.of(context)
                                                            .textTheme
                                                            .bodyMedium!
                                                            .copyWith(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400,
                                                              fontSize: 10,
                                                              color:
                                                                  Theme.of(
                                                                    context,
                                                                  ).disabledColor,
                                                            ),
                                                      ),
                                                    )
                                                    : const SizedBox(),
                                              ],
                                            ),
                                          ),
                                          SizedBox(
                                            height: 14,
                                            width: 14,
                                            child: SvgPicture.asset(
                                              DefaultImages.drop,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                      Text(
                        "Amount",
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "How much would you like to transfer?",
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          fontWeight: FontWeight.w400,
                          fontSize: 15,
                          color: Theme.of(context).disabledColor,
                        ),
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        textAlign: TextAlign.center,
                        controller: TextEditingController(text: "\$275.00"),
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                        ),
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.only(
                            left: 0,
                            right: 0,
                          ),
                          border: UnderlineInputBorder(
                            borderSide: BorderSide(
                              color: Theme.of(
                                context,
                              ).dividerColor.withOpacity(0.5),
                            ),
                          ),
                          enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                              color: Theme.of(
                                context,
                              ).dividerColor.withOpacity(0.5),
                            ),
                          ),
                          hintText: "Enter phone number",
                          hintStyle: Theme.of(
                            context,
                          ).textTheme.bodyLarge!.copyWith(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: Theme.of(context).dividerColor,
                          ),
                        ),
                      ),
                      const SizedBox(height: 15),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          for (var i = 0; i < 3; i++)
                            Padding(
                              padding: const EdgeInsets.only(right: 10),
                              child: Container(
                                height: 36,
                                width: Get.width / 4,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(9999),
                                  color: HexColor(
                                    AppTheme.secondaryColorString!,
                                  ).withOpacity(0.1),
                                ),
                                child: Center(
                                  child: Text(
                                    i == 0
                                        ? "\$100.00"
                                        : i == 1
                                        ? "\$250.00"
                                        : "\$500.00",
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodyMedium!.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14,
                                      color: HexColor(
                                        AppTheme.secondaryColorString!,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 30),
                      Text(
                        "Pin",
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(height: 5),
                      TextFormField(
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                        decoration: InputDecoration(
                          suffixIcon: Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: SvgPicture.asset(
                              DefaultImages.eye,
                              color: Theme.of(context).dividerColor,
                            ),
                          ),
                          contentPadding: const EdgeInsets.only(
                            left: 0,
                            right: 0,
                            top: 13,
                          ),
                          border: UnderlineInputBorder(
                            borderSide: BorderSide(
                              color: Theme.of(
                                context,
                              ).dividerColor.withOpacity(0.5),
                            ),
                          ),
                          enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                              color: Theme.of(
                                context,
                              ).dividerColor.withOpacity(0.5),
                            ),
                          ),
                          hintText: "Enter Your Pin",
                          hintStyle: Theme.of(
                            context,
                          ).textTheme.bodyLarge!.copyWith(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: Theme.of(context).dividerColor,
                          ),
                        ),
                      ),
                      const SizedBox(height: 50),
                    ],
                  ),
                ],
              ),
            ),
            CustomButton(
              text: "Continue",
              onTap: () {
                Get.to(
                  const SuccessScreen(text: "Top Up Success"),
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
    );
  }
}
