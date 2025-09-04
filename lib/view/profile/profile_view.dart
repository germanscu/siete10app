// ignore_for_file: deprecated_member_use

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../config/images.dart';
import '../../config/textstyle.dart';
import '../../controller/home_controller.dart';
import '../../main.dart';
import '../../view/auth/onboarding_screen.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  final homeController = Get.put(HomeController());
  @override
  Widget build(BuildContext context) {
    int light = 1;
    int dark = 2;
    changeColor(int color) {
      if (color == light) {
        MyApp.setCustomeTheme(context, 6);
      } else {
        MyApp.setCustomeTheme(context, 7);
      }
    }

    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: MediaQuery.of(context).padding.top + 15),
          Center(
            child: Text(
              "Profile",
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                fontWeight: FontWeight.w600,
                fontSize: 24,
              ),
            ),
          ),
          Expanded(
            child: ListView(
              physics: const ClampingScrollPhysics(),
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        height: 112,
                        width: 112,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(DefaultImages.profileImage),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Center(
                      child: Text(
                        "Arya Wijaya",
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 24,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Center(
                      child: Text(
                        "+62 8123456789",
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                          color: Theme.of(context).disabledColor,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Column(
                      children: [
                        for (var i = 0; i < 6; i++)
                          GestureDetector(
                            onTap: () {
                              if (i == 5) {
                                Get.offAll(
                                  const OnBoardingScreen(),
                                  transition: Transition.rightToLeft,
                                );
                              }
                            },
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 20),
                              child: Row(
                                children: [
                                  Container(
                                    height: 40,
                                    width: 40,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: HexColor(
                                        AppTheme.secondaryColorString!,
                                      ).withOpacity(0.1),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: SvgPicture.asset(
                                        i == 0
                                            ? DefaultImages.h19
                                            : i == 1
                                            ? DefaultImages.h38
                                            : i == 2
                                            ? DefaultImages.h37
                                            : i == 3
                                            ? DefaultImages.h13
                                            : i == 4
                                            ? DefaultImages.h15
                                            : DefaultImages.h37,
                                        color: HexColor(
                                          AppTheme.secondaryColorString!,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Text(
                                      i == 0
                                          ? "My Account"
                                          : i == 1
                                          ? "Privacy Policy"
                                          : i == 2
                                          ? "Setting"
                                          : i == 3
                                          ? "Help Center"
                                          : i == 4
                                          ? "Contact"
                                          : "Logout",
                                      style: Theme.of(
                                        context,
                                      ).textTheme.bodyMedium!.copyWith(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 22,
                                    width: 22,
                                    child: SvgPicture.asset(
                                      DefaultImages.h14,
                                      color: Theme.of(context).disabledColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                    Row(
                      children: [
                        Container(
                          height: 40,
                          width: 40,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: HexColor(
                              AppTheme.secondaryColorString!,
                            ).withOpacity(0.1),
                          ),
                          child: Icon(
                            Icons.language,
                            color: HexColor(AppTheme.secondaryColorString!),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Text(
                            "Dark Mode",
                            style: Theme.of(
                              context,
                            ).textTheme.bodyMedium!.copyWith(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 20,
                          child: CupertinoSwitch(
                            value: homeController.dark.value,
                            onChanged: (v) {
                              homeController.dark.value = v;
                              if (AppTheme.isLightTheme == true) {
                                changeColor(dark);
                              } else {
                                changeColor(light);
                              }
                              setState(() {});
                            },
                            activeColor: HexColor(AppTheme.primaryColorString!),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 60),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
