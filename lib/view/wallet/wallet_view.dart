// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../config/images.dart';
import '../../config/textstyle.dart';
import '../../controller/home_controller.dart';

class WalletView extends StatefulWidget {
  const WalletView({super.key});

  @override
  State<WalletView> createState() => _WalletViewState();
}

class _WalletViewState extends State<WalletView> {
  final homeController = Get.put(HomeController());
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: MediaQuery.of(context).padding.top + 15),
        Center(
          child: Text(
            "Wallet",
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
                  SizedBox(
                    height: 210,
                    width: Get.width,
                    child: PageView.builder(
                      itemCount: 3,
                      physics: const ClampingScrollPhysics(),
                      scrollDirection: Axis.horizontal,
                      onPageChanged: (v) {
                        homeController.item.value = v;
                      },
                      itemBuilder: (BuildContext context, int index) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 20, left: 20),
                          child: Container(
                            height: 208,
                            width: Get.width - 60,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(
                                  index == 0
                                      ? DefaultImages.h5
                                      : index == 1
                                      ? DefaultImages.h6
                                      : DefaultImages.h7,
                                ),
                                fit: BoxFit.fill,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 15),
                  Obx(
                    () => Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        homeController.item.value == 0
                            ? Container(
                              height: 6,
                              width: 16,
                              decoration: BoxDecoration(
                                color: HexColor(AppTheme.primaryColorString!),
                                borderRadius: BorderRadius.circular(6),
                              ),
                            )
                            : CircleAvatar(
                              radius: 4,
                              backgroundColor: Theme.of(
                                context,
                              ).dividerColor.withOpacity(0.5),
                            ),
                        const SizedBox(width: 6),
                        homeController.item.value == 1
                            ? Container(
                              height: 6,
                              width: 16,
                              decoration: BoxDecoration(
                                color: HexColor(AppTheme.primaryColorString!),
                                borderRadius: BorderRadius.circular(6),
                              ),
                            )
                            : CircleAvatar(
                              radius: 4,
                              backgroundColor: Theme.of(
                                context,
                              ).dividerColor.withOpacity(0.5),
                            ),
                        const SizedBox(width: 6),
                        homeController.item.value == 2
                            ? Container(
                              height: 6,
                              width: 16,
                              decoration: BoxDecoration(
                                color: HexColor(AppTheme.primaryColorString!),
                                borderRadius: BorderRadius.circular(6),
                              ),
                            )
                            : CircleAvatar(
                              radius: 4,
                              backgroundColor: Theme.of(
                                context,
                              ).dividerColor.withOpacity(0.5),
                            ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.only(right: 20, left: 20),
                    child: Container(
                      height: 74,
                      decoration: BoxDecoration(
                        color:
                            AppTheme.isLightTheme == true
                                ? Theme.of(context).appBarTheme.backgroundColor
                                : HexColor('#23252E'),
                        borderRadius: BorderRadius.circular(10),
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
                        padding: const EdgeInsets.only(left: 14, right: 14),
                        child: Row(
                          children: [
                            SizedBox(
                              height: 50,
                              width: 50,
                              child: SvgPicture.asset(DefaultImages.h40),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              flex: 2,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "Withdraw",
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodyMedium!.copyWith(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                    ),
                                  ),
                                  const SizedBox(height: 7),
                                  Text(
                                    "Take back money",
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodyMedium!.copyWith(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 12,
                                      color: Theme.of(context).disabledColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              child: Container(
                                height: 45,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: HexColor(AppTheme.primaryColorString!),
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
                                child: Center(
                                  child: Text(
                                    "Withdraw",
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodyMedium!.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  Padding(
                    padding: const EdgeInsets.only(right: 20, left: 20),
                    child: Text(
                      "Total Spending",
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  Padding(
                    padding: const EdgeInsets.only(right: 20, left: 20),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: Container(
                            height: 167,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(
                                  AppTheme.isLightTheme == true
                                      ? DefaultImages.h26
                                      : DefaultImages.h26Dark,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              for (var i = 0; i < 4; i++)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 5),
                                  child: Container(
                                    height: 32,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      color:
                                          i == 1
                                              ? HexColor(
                                                AppTheme.secondaryColorString!,
                                              )
                                              : Colors.transparent,
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.only(
                                        left: 10,
                                        right: 10,
                                      ),
                                      child: Row(
                                        children: [
                                          CircleAvatar(
                                            radius: 7,
                                            backgroundColor:
                                                i == 0
                                                    ? HexColor(
                                                      AppTheme
                                                          .primaryColorString!,
                                                    )
                                                    : i == 1
                                                    ? HexColor(
                                                      AppTheme
                                                          .whiteColorString!,
                                                    )
                                                    : HexColor(
                                                      AppTheme
                                                          .secondaryColorString!,
                                                    ),
                                          ),
                                          const SizedBox(width: 10),
                                          Text(
                                            i == 0
                                                ? "Grocery"
                                                : i == 1
                                                ? "Food"
                                                : i == 2
                                                ? "Top Up"
                                                : "Equipment",
                                            style: Theme.of(
                                              context,
                                            ).textTheme.bodyMedium!.copyWith(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 10,
                                              color:
                                                  i == 1
                                                      ? HexColor(
                                                        AppTheme
                                                            .whiteColorString!,
                                                      )
                                                      : Theme.of(context)
                                                          .textTheme
                                                          .bodyLarge!
                                                          .color,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 50),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
