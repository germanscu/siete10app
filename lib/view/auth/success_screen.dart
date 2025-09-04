// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../config/images.dart';
import '../../config/textstyle.dart';
import '../../view/tab_screen.dart';
import '../../widget/custom_button.dart';

class SuccessScreen extends StatefulWidget {
  final String text;
  const SuccessScreen({super.key, required this.text});

  @override
  State<SuccessScreen> createState() => _SuccessScreenState();
}

class _SuccessScreenState extends State<SuccessScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: Get.height,
        width: Get.width,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(DefaultImages.sucess),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                widget.text,
                style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  fontSize: 30,
                  fontWeight: FontWeight.w700,
                  color: HexColor(AppTheme.whiteColorString!),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                "You Have Successfully\ntop up the wallet",
                style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                  color: HexColor(AppTheme.whiteColorString!),
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 50),
              CustomButton(
                text: "Back to home",
                onTap: () {
                  Get.offAll(
                    const TabScreen(),
                    transition: Transition.rightToLeft,
                  );
                },
                height: 64,
              ),
              SizedBox(height: Get.height / 8),
            ],
          ),
        ),
      ),
    );
  }
}
