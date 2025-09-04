// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../config/images.dart';
import '../../config/textstyle.dart';
import '../../view/auth/face_screen.dart';
import '../../view/tab_screen.dart';
import '../../widget/custom_button.dart';
import '../../widget/custom_textfiled.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
      body: Padding(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: MediaQuery.of(context).padding.top + 15,
          bottom: 30,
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
                      color: Theme.of(context).dividerColor,
                    ),
                  ),
                ),
                Text(
                  "Set Up Profile",
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Get.offAll(
                      const TabScreen(),
                      transition: Transition.rightToLeft,
                    );
                  },
                  child: Text(
                    "Skip",
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: HexColor(AppTheme.grayColorString!),
                    ),
                  ),
                ),
              ],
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
                      Center(
                        child: Stack(
                          alignment: Alignment.bottomRight,
                          children: [
                            Container(
                              height: 112,
                              width: 112,
                              decoration: BoxDecoration(
                                color: HexColor(
                                  AppTheme.primaryColorString!,
                                ).withOpacity(0.1),
                                shape: BoxShape.circle,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(28.0),
                                child: SvgPicture.asset(DefaultImages.profile),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 15),
                              child: Container(
                                height: 26,
                                width: 26,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: HexColor(AppTheme.primaryColorString!),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(6.0),
                                  child: SvgPicture.asset(DefaultImages.edit),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 30),
                      Text(
                        "Personal Information",
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 20),
                      CustomTextField(
                        label: "Full Name",
                        hintText: "Enter full name",
                        textEditingController: TextEditingController(),
                        sufix: Padding(
                          padding: const EdgeInsets.only(top: 24, bottom: 24),
                          child: SvgPicture.asset(
                            DefaultImages.drop,
                            color: Colors.transparent,
                          ),
                        ),
                      ),
                      const SizedBox(height: 15),
                      CustomTextField(
                        label: "Contact Number",
                        hintText: "Contact Number",
                        textEditingController: TextEditingController(),
                        sufix: Padding(
                          padding: const EdgeInsets.only(top: 24, bottom: 24),
                          child: SvgPicture.asset(
                            DefaultImages.drop,
                            color: Colors.transparent,
                          ),
                        ),
                      ),
                      const SizedBox(height: 15),
                      Row(
                        children: [
                          Expanded(
                            child: CustomTextField(
                              label: "Date of Birth",
                              hintText: "Date",
                              textEditingController: TextEditingController(),
                              sufix: Padding(
                                padding: const EdgeInsets.only(
                                  top: 24,
                                  bottom: 24,
                                ),
                                child: SvgPicture.asset(DefaultImages.drop),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: CustomTextField(
                              label: "",
                              hintText: "Month",
                              textEditingController: TextEditingController(),
                              sufix: Padding(
                                padding: const EdgeInsets.only(
                                  top: 24,
                                  bottom: 24,
                                ),
                                child: SvgPicture.asset(DefaultImages.drop),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: CustomTextField(
                              label: "",
                              hintText: "Year",
                              textEditingController: TextEditingController(),
                              sufix: Padding(
                                padding: const EdgeInsets.only(
                                  top: 24,
                                  bottom: 24,
                                ),
                                child: SvgPicture.asset(DefaultImages.drop),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),
                      CustomTextField(
                        label: "Gender",
                        hintText: "Select Your gender",
                        textEditingController: TextEditingController(),
                        sufix: Padding(
                          padding: const EdgeInsets.only(top: 24, bottom: 24),
                          child: SvgPicture.asset(DefaultImages.drop),
                        ),
                      ),
                      const SizedBox(height: 30),
                    ],
                  ),
                ],
              ),
            ),
            CustomButton(
              text: "Continue",
              onTap: () {
                Get.to(const FaceScreen(), transition: Transition.rightToLeft);
              },
              height: 64,
              bg: HexColor(AppTheme.primaryColorString!),
            ),
          ],
        ),
      ),
    );
  }
}
