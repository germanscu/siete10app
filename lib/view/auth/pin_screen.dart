// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';

import '../../config/images.dart';
import '../../config/textstyle.dart';
import '../../view/auth/profile_screen.dart';

class PinScreen extends StatefulWidget {
  const PinScreen({super.key});

  @override
  State<PinScreen> createState() => _PinScreenState();
}

class _PinScreenState extends State<PinScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: Get.height,
        width: Get.width,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(DefaultImages.curve),
            fit: BoxFit.fill,
          ),
        ),
        child: ListView(
          padding: EdgeInsets.zero,
          physics: const ClampingScrollPhysics(),
          children: [
            Padding(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: MediaQuery.of(context).padding.top + 40,
                bottom: 30,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Text(
                      "Crate a Secure Pin\nFor Your Account",
                      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: HexColor(AppTheme.whiteColorString!),
                        height: 1.4,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 30),
                  Text(
                    "Create 6 digit Pin",
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: HexColor(AppTheme.whiteColorString!),
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: Pinput(
                      onCompleted: (v) {
                        Get.to(
                          const ProfileScreen(),
                          transition: Transition.rightToLeft,
                        );
                      },
                      length: 6,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      disabledPinTheme: PinTheme(
                        textStyle: Theme.of(
                          context,
                        ).textTheme.bodyLarge!.copyWith(fontSize: 0),
                        height: 10,
                        width: 10,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: HexColor(AppTheme.whiteColorString!),
                          ),
                        ),
                      ),
                      defaultPinTheme: PinTheme(
                        textStyle: Theme.of(
                          context,
                        ).textTheme.bodyLarge!.copyWith(fontSize: 0),
                        height: 10,
                        width: 10,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: HexColor(AppTheme.whiteColorString!),
                          ),
                        ),
                      ),
                      focusedPinTheme: PinTheme(
                        textStyle: Theme.of(
                          context,
                        ).textTheme.bodyLarge!.copyWith(fontSize: 0),
                        height: 10,
                        width: 10,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: HexColor(AppTheme.whiteColorString!),
                        ),
                      ),
                      followingPinTheme: PinTheme(
                        textStyle: Theme.of(
                          context,
                        ).textTheme.bodyLarge!.copyWith(fontSize: 0),
                        height: 10,
                        width: 10,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: HexColor(AppTheme.whiteColorString!),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 50),
                  Text(
                    "Please don’t use 123456",
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: HexColor(AppTheme.whiteColorString!),
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    "Avoid generic numbers like 111111 or 000000",
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: HexColor(AppTheme.whiteColorString!),
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    "Don’t use your birthday date as a PPIN numbers ",
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: HexColor(AppTheme.whiteColorString!),
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
