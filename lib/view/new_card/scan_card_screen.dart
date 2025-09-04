// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../config/images.dart';
import '../../config/textstyle.dart';
import '../../controller/home_controller.dart';

class ScanCardScreen extends StatefulWidget {
  const ScanCardScreen({super.key});

  @override
  State<ScanCardScreen> createState() => _ScanCardScreenState();
}

class _ScanCardScreenState extends State<ScanCardScreen> {
  final homeController = Get.put(HomeController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
      bottomNavigationBar: Container(
        height: 90 + MediaQuery.of(context).padding.bottom,
        width: Get.width,
        decoration: BoxDecoration(
          color:
              AppTheme.isLightTheme == true
                  ? Theme.of(context).appBarTheme.backgroundColor
                  : HexColor('#17181D'),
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
        child: Obx(
          () => Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              GestureDetector(
                onTap: () {
                  homeController.code.value = true;
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 28,
                      width: 28,
                      child: Image.asset(
                        DefaultImages.code,
                        color:
                            homeController.code.value == true
                                ? HexColor(AppTheme.primaryColorString!)
                                : Theme.of(context).dividerColor,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      "Your QR Code",
                      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color:
                            homeController.code.value == true
                                ? HexColor(AppTheme.primaryColorString!)
                                : Theme.of(context).dividerColor,
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () {
                  homeController.code.value = false;
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 28,
                      width: 28,
                      child: SvgPicture.asset(
                        DefaultImages.h25,
                        color:
                            homeController.code.value == false
                                ? HexColor(AppTheme.primaryColorString!)
                                : Theme.of(context).disabledColor,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      "Scan QR Code",
                      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color:
                            homeController.code.value == false
                                ? HexColor(AppTheme.primaryColorString!)
                                : Theme.of(context).dividerColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: MediaQuery.of(context).padding.top + 15,
        ),
        child: Column(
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
                  "Scan Qr Code",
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
              child: Padding(
                padding: const EdgeInsets.only(top: 20, bottom: 20),
                child: Container(
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(DefaultImages.h36),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
