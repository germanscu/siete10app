// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../config/images.dart';
import '../config/textstyle.dart';
import '../controller/home_controller.dart';
import '../view/analytics/analytics_view.dart';
import '../view/home/home_view.dart';
import '../view/new_card/scan_card_screen.dart';
import '../view/profile/profile_view.dart';
import '../view/wallet/wallet_view.dart';

class TabScreen extends StatefulWidget {
  const TabScreen({super.key});

  @override
  State<TabScreen> createState() => _TabScreenState();
}

class _TabScreenState extends State<TabScreen> {
  final homeController = Get.put(HomeController());
  @override
  void initState() {
    homeController.flag.value = 0;
    homeController.item.value = 0;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: GestureDetector(
        onTap: () {
          Get.to(const ScanCardScreen(), transition: Transition.rightToLeft);
        },
        child: Container(
          height: 66,
          width: 66,
          decoration: BoxDecoration(
            color: HexColor(AppTheme.secondaryColorString!),
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.add,
            color: HexColor(AppTheme.whiteColorString!),
            size: 35,
          ),
        ),
      ),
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
              tabIcon(
                DefaultImages.h32,
                homeController.flag.value == 0
                    ? HexColor(AppTheme.primaryColorString!)
                    : Theme.of(context).dividerColor.withOpacity(0.5),
                homeController.flag.value == 0
                    ? HexColor(AppTheme.primaryColorString!)
                    : Colors.transparent,
                () {
                  homeController.flag.value = 0;
                },
              ),
              Padding(
                padding: const EdgeInsets.only(right: 30),
                child: tabIcon(
                  DefaultImages.h18,
                  homeController.flag.value == 1
                      ? HexColor(AppTheme.primaryColorString!)
                      : Theme.of(context).dividerColor.withOpacity(0.5),
                  homeController.flag.value == 1
                      ? HexColor(AppTheme.primaryColorString!)
                      : Colors.transparent,
                  () {
                    homeController.flag.value = 1;
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 30),
                child: tabIcon(
                  DefaultImages.h17,
                  homeController.flag.value == 2
                      ? HexColor(AppTheme.primaryColorString!)
                      : Theme.of(context).dividerColor.withOpacity(0.5),
                  homeController.flag.value == 2
                      ? HexColor(AppTheme.primaryColorString!)
                      : Colors.transparent,
                  () {
                    homeController.flag.value = 2;
                  },
                ),
              ),
              tabIcon(
                DefaultImages.h19,
                homeController.flag.value == 3
                    ? HexColor(AppTheme.primaryColorString!)
                    : Theme.of(context).dividerColor.withOpacity(0.5),
                homeController.flag.value == 3
                    ? HexColor(AppTheme.primaryColorString!)
                    : Colors.transparent,
                () {
                  homeController.flag.value = 3;
                },
              ),
            ],
          ),
        ),
      ),
      body: Obx(
        () =>
            homeController.flag.value == 0
                ? const HomeView()
                : homeController.flag.value == 1
                ? const AnalyticsView()
                : homeController.flag.value == 2
                ? const WalletView()
                : const ProfileView(),
      ),
    );
  }
}

Widget tabIcon(String icon, Color color, Color line, VoidCallback onTap) {
  return GestureDetector(
    onTap: () {
      onTap();
    },
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          height: 28,
          width: 28,
          child: SvgPicture.asset(icon, color: color),
        ),
        const SizedBox(height: 4),
        Container(height: 3, width: 12, color: line),
      ],
    ),
  );
}
