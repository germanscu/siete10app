// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../config/images.dart';
import '../../config/textstyle.dart';
import '../../view/home/topup_detail_screen.dart';
import '../../view/new_card/new_card_screen.dart';

class TopupScreen extends StatefulWidget {
  const TopupScreen({super.key});

  @override
  State<TopupScreen> createState() => _TopupScreenState();
}

class _TopupScreenState extends State<TopupScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: Get.height,
        width: Get.width,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(DefaultImages.topup),
            fit: BoxFit.fill,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.only(
            top: MediaQuery.of(context).padding.top + 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Padding(
                  padding: const EdgeInsets.only(left: 20, right: 20),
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
              ),
              const SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20),
                child: Text(
                  "How would you like\nto top up? ",
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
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
                  ),
                  child: ListView(
                    padding: EdgeInsets.zero,
                    physics: const ClampingScrollPhysics(),
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                          left: 20,
                          right: 20,
                          top: 30,
                          bottom: 20,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Credit/Debit card",
                              style: Theme.of(
                                context,
                              ).textTheme.bodyLarge!.copyWith(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Theme.of(context).dividerColor,
                              ),
                            ),
                            const SizedBox(height: 20),
                            container(
                              SizedBox(
                                height: 40,
                                width: 40,
                                child: Image.asset(DefaultImages.h27),
                              ),
                              "Add New Card",
                              () {
                                Get.to(
                                  const NewCardScreen(),
                                  transition: Transition.rightToLeft,
                                );
                              },
                            ),
                            const SizedBox(height: 18),
                            container(
                              SizedBox(
                                height: 40,
                                width: 40,
                                child: Image.asset(DefaultImages.card),
                              ),
                              "MasterCard",
                              () {
                                Get.to(
                                  const TopupDetailScreen(),
                                  transition: Transition.rightToLeft,
                                );
                              },
                            ),
                            const SizedBox(height: 30),
                            Text(
                              "Bank Transfer",
                              style: Theme.of(
                                context,
                              ).textTheme.bodyLarge!.copyWith(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Theme.of(context).dividerColor,
                              ),
                            ),
                            const SizedBox(height: 20),
                            container(
                              SizedBox(
                                height: 40,
                                width: 40,
                                child: Image.asset(DefaultImages.h9),
                              ),
                              "Citi Bank",
                              () {
                                Get.to(
                                  const TopupDetailScreen(),
                                  transition: Transition.rightToLeft,
                                );
                              },
                            ),
                            const SizedBox(height: 18),
                            container(
                              SizedBox(
                                height: 40,
                                width: 40,
                                child: Image.asset(DefaultImages.h10),
                              ),
                              "Bank of America",
                              () {
                                Get.to(
                                  const TopupDetailScreen(),
                                  transition: Transition.rightToLeft,
                                );
                              },
                            ),
                            const SizedBox(height: 18),
                            container(
                              SizedBox(
                                height: 40,
                                width: 40,
                                child: Padding(
                                  padding: const EdgeInsets.all(7.0),
                                  child: Image.asset(DefaultImages.h11),
                                ),
                              ),
                              "Other Banks",
                              () {
                                Get.to(
                                  const TopupDetailScreen(),
                                  transition: Transition.rightToLeft,
                                );
                              },
                            ),
                            const SizedBox(height: 30),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget container(Widget image, String text, VoidCallback onTap) {
    return GestureDetector(
      onTap: () {
        onTap();
      },
      child: Container(
        height: 56,
        width: Get.width,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color:
              AppTheme.isLightTheme == true
                  ? HexColor('#EFF3F8')
                  : HexColor('#23252E'),
        ),
        child: Padding(
          padding: const EdgeInsets.only(left: 14, right: 14),
          child: Row(
            children: [
              image,
              const SizedBox(width: 14),
              Text(
                text,
                style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
