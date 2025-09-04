// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../config/images.dart';
import '../../view/auth/success_screen.dart';
import '../../widget/custom_button.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
      body: Padding(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: MediaQuery.of(context).padding.top + 15,
          bottom: 20,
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
                  "Confirm New\nAccount",
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    height: 1.8,
                  ),
                  textAlign: TextAlign.center,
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
            const Expanded(child: SizedBox()),
            Center(
              child: Container(
                height: 160,
                width: 160,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(DefaultImages.profileImage),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            Center(
              child: Text(
                "Welcome",
                style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Theme.of(context).disabledColor,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Center(
              child: Text(
                "Arya Wijaya",
                style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const Expanded(child: SizedBox()),
            CustomButton(
              text: "Create My Account",
              onTap: () {
                Get.to(
                  const SuccessScreen(text: "Your Account Set"),
                  transition: Transition.rightToLeft,
                );
              },
              height: 64,
            ),
            const Expanded(child: SizedBox()),
          ],
        ),
      ),
    );
  }
}
