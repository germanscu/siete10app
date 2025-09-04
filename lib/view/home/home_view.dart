// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../config/images.dart';
import '../../config/textstyle.dart';
import '../../controller/home_controller.dart';
import '../../view/bill/bill_screen.dart';
import '../../view/home/select_card_screen.dart';
import '../../view/transaction/transaction_screen.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final homeController = Get.put(HomeController());
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top + 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20),
            child: Row(
              children: [
                Container(
                  height: 52,
                  width: 52,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(DefaultImages.profileImage),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Good Morning",
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          fontWeight: FontWeight.w500,
                          fontSize: 12,
                          color: Theme.of(context).disabledColor,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        "Arya Wijaya",
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 28,
                  width: 28,
                  child: SvgPicture.asset(DefaultImages.h33),
                ),
              ],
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
                      height: 215,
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
                            padding: const EdgeInsets.only(
                              right: 20,
                              left: 20,
                              bottom: 6,
                            ),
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
                      padding: const EdgeInsets.only(left: 20, right: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Featured",
                            style: Theme.of(
                              context,
                            ).textTheme.bodyMedium!.copyWith(
                              fontWeight: FontWeight.w600,
                              fontSize: 18,
                            ),
                          ),
                          SizedBox(
                            height: 10,
                            width: 25,
                            child: SvgPicture.asset(DefaultImages.h31),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.only(left: 20, right: 20),
                      child: Row(
                        children: [
                          feature(DefaultImages.h1, "Transfer", () {
                            Get.to(
                              const SelectCardScreen(text: "Transfer"),
                              transition: Transition.rightToLeft,
                            );
                          }),
                          const SizedBox(width: 20),
                          feature(DefaultImages.h2, "Request", () {
                            Get.to(
                              const SelectCardScreen(text: "Request"),
                              transition: Transition.rightToLeft,
                            );
                          }),
                          const SizedBox(width: 20),
                          feature(DefaultImages.h3, "Top Up", () {
                            Get.to(
                              const SelectCardScreen(text: "Top Up"),
                              transition: Transition.rightToLeft,
                            );
                          }),
                          const SizedBox(width: 20),
                          feature(DefaultImages.h4, "Bill", () {
                            Get.to(
                              const BillScreen(),
                              transition: Transition.rightToLeft,
                            );
                          }),
                        ],
                      ),
                    ),
                    const SizedBox(height: 30),
                    GestureDetector(
                      onTap: () {
                        Get.to(
                          const TransactionScreen(),
                          transition: Transition.rightToLeft,
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.only(left: 20, right: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Last activity",
                              style: Theme.of(
                                context,
                              ).textTheme.bodyMedium!.copyWith(
                                fontWeight: FontWeight.w600,
                                fontSize: 18,
                              ),
                            ),
                            SizedBox(
                              height: 10,
                              width: 25,
                              child: SvgPicture.asset(DefaultImages.h31),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    Column(
                      children: [
                        for (var i = 0; i < 2; i++)
                          Padding(
                            padding: const EdgeInsets.only(
                              bottom: 20,
                              left: 20,
                              right: 20,
                            ),
                            child: Container(
                              height: 90,
                              width: Get.width,
                              decoration: BoxDecoration(
                                color:
                                    AppTheme.isLightTheme == true
                                        ? HexColor('#FBFCFF')
                                        : HexColor('#23252E'),
                                borderRadius: BorderRadius.circular(20),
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
                                  left: 20,
                                  right: 20,
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      height: 54,
                                      width: 54,
                                      decoration: BoxDecoration(
                                        boxShadow: [
                                          BoxShadow(
                                            color: HexColor(
                                              '#C4C4C4',
                                            ).withOpacity(0.1),
                                            blurRadius: 1,
                                            spreadRadius: 1.5,
                                            blurStyle: BlurStyle.outer,
                                          ),
                                        ],
                                        color:
                                            AppTheme.isLightTheme == true
                                                ? HexColor('#FBFCFF')
                                                : HexColor('#1D1E25'),
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(6.0),
                                        child: Image.asset(DefaultImages.h28),
                                      ),
                                    ),
                                    const SizedBox(width: 14),
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Paypal Income",
                                            style: Theme.of(
                                              context,
                                            ).textTheme.bodyMedium!.copyWith(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 14,
                                            ),
                                          ),
                                          const SizedBox(height: 7),
                                          Text(
                                            "Today",
                                            style: Theme.of(
                                              context,
                                            ).textTheme.bodyMedium!.copyWith(
                                              fontWeight: FontWeight.w400,
                                              fontSize: 12,
                                              color:
                                                  Theme.of(
                                                    context,
                                                  ).disabledColor,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Text(
                                      "+Rp. 500K",
                                      style: Theme.of(
                                        context,
                                      ).textTheme.bodyMedium!.copyWith(
                                        fontWeight: FontWeight.w600,
                                        color: HexColor(
                                          AppTheme.primaryColorString!,
                                        ),
                                        fontSize: 16,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 50),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget feature(String icon, String text, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          onTap();
        },
        child: Column(
          children: [
            Container(
              height: 64,
              width: 64,
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Theme.of(
                      context,
                    ).textTheme.bodyLarge!.color!.withOpacity(0.02),
                    spreadRadius: 1.5,
                    blurRadius: 0.1,
                  ),
                ],
                borderRadius: BorderRadius.circular(20),
                color:
                    AppTheme.isLightTheme == true
                        ? Theme.of(context).appBarTheme.backgroundColor
                        : HexColor('#23252E').withOpacity(0.75),
              ),
              child: SvgPicture.asset(icon),
            ),
            const SizedBox(height: 10),
            Text(
              text,
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
