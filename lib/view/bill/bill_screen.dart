// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../config/images.dart';
import '../../config/textstyle.dart';
import '../../view/bill/all_bill_screen.dart';
import '../../widget/custom_button.dart';

class BillScreen extends StatefulWidget {
  const BillScreen({super.key});

  @override
  State<BillScreen> createState() => _BillScreenState();
}

class _BillScreenState extends State<BillScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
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
                  "Bill Pay",
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(
                  height: 28,
                  width: 28,
                  child: SvgPicture.asset(DefaultImages.h33),
                ),
              ],
            ),
            Expanded(
              child: ListView(
                physics: const ClampingScrollPhysics(),
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color:
                              AppTheme.isLightTheme == true
                                  ? Theme.of(
                                    context,
                                  ).appBarTheme.backgroundColor
                                  : HexColor('#23252E'),
                          borderRadius: BorderRadius.circular(20),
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
                          padding: const EdgeInsets.all(20.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "You have unpaid bill",
                                          style: Theme.of(
                                            context,
                                          ).textTheme.bodyLarge!.copyWith(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400,
                                            color:
                                                Theme.of(context).dividerColor,
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        Text(
                                          "\$20.00",
                                          style: Theme.of(
                                            context,
                                          ).textTheme.bodyLarge!.copyWith(
                                            fontSize: 32,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    child: Column(
                                      children: [
                                        Container(
                                          height: 38,
                                          width: Get.width / 4,
                                          decoration: BoxDecoration(
                                            image: DecorationImage(
                                              image: AssetImage(
                                                AppTheme.isLightTheme == true
                                                    ? DefaultImages.c2
                                                    : DefaultImages.c1,
                                              ),
                                              fit: BoxFit.fill,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 5),
                                        Text(
                                          "Last Aug 2",
                                          style: Theme.of(
                                            context,
                                          ).textTheme.bodyLarge!.copyWith(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400,
                                            color:
                                                Theme.of(context).dividerColor,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),
                              CustomButton(
                                text: "Pay Now",
                                onTap: () {},
                                height: 52,
                                bg: HexColor(AppTheme.primaryColorString!),
                                radius: BorderRadius.circular(10),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          for (var i = 0; i < 4; i++)
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  Get.to(
                                    const AllBillScreen(),
                                    transition: Transition.rightToLeft,
                                  );
                                },
                                child: Padding(
                                  padding: const EdgeInsets.only(right: 14),
                                  child: Column(
                                    children: [
                                      Container(
                                        height: 70.15,
                                        width: 70.15,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            21.92,
                                          ),
                                          color:
                                              i == 0
                                                  ? HexColor(
                                                    AppTheme
                                                        .primaryColorString!,
                                                  )
                                                  : i == 1
                                                  ? HexColor('#5BCBEF')
                                                  : i == 2
                                                  ? HexColor(
                                                    AppTheme
                                                        .secondaryColorString!,
                                                  )
                                                  : HexColor('#5581EF'),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(22.0),
                                          child: Image.asset(
                                            i == 0
                                                ? DefaultImages.b1
                                                : i == 1
                                                ? DefaultImages.b4
                                                : i == 2
                                                ? DefaultImages.b5
                                                : DefaultImages.more,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      Text(
                                        i == 0
                                            ? "Electricity"
                                            : i == 1
                                            ? "Water"
                                            : i == 2
                                            ? "Internet"
                                            : "More",
                                        style: Theme.of(
                                          context,
                                        ).textTheme.bodyLarge!.copyWith(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 30),
                      Text(
                        "Last activity",
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Column(
                        children: [
                          for (var i = 0; i < 3; i++)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 20),
                              child: Container(
                                height: 84,
                                width: Get.width,
                                decoration: BoxDecoration(
                                  color:
                                      AppTheme.isLightTheme == true
                                          ? Theme.of(
                                            context,
                                          ).appBarTheme.backgroundColor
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
                                    left: 14,
                                    right: 14,
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        height: 56,
                                        width: 56,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            17.68,
                                          ),
                                          color:
                                              AppTheme.isLightTheme == true
                                                  ? Theme.of(
                                                    context,
                                                  ).appBarTheme.backgroundColor
                                                  : HexColor('#17181D'),
                                          boxShadow: [
                                            BoxShadow(
                                              color:
                                                  AppTheme.isLightTheme == true
                                                      ? HexColor(
                                                        '#4261FF',
                                                      ).withOpacity(0.04)
                                                      : HexColor(
                                                        '#071135',
                                                      ).withOpacity(0.04),
                                            ),
                                          ],
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(16.0),
                                          child: Image.asset(
                                            i == 0
                                                ? DefaultImages.b1
                                                : i == 1
                                                ? DefaultImages.b4
                                                : DefaultImages.b2,
                                            color: HexColor(
                                              i == 1
                                                  ? AppTheme
                                                      .secondaryColorString!
                                                  : AppTheme
                                                      .primaryColorString!,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 14),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              i == 0
                                                  ? "Electricity"
                                                  : i == 1
                                                  ? "Water"
                                                  : "Television",
                                              style: Theme.of(
                                                context,
                                              ).textTheme.bodyLarge!.copyWith(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            const SizedBox(height: 10),
                                            Text(
                                              "Aug 1, 2022",
                                              style: Theme.of(
                                                context,
                                              ).textTheme.bodyLarge!.copyWith(
                                                fontSize: 11,
                                                fontWeight: FontWeight.w400,
                                                color:
                                                    Theme.of(
                                                      context,
                                                    ).dividerColor,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Text(
                                        "-\$20.00",
                                        style: Theme.of(
                                          context,
                                        ).textTheme.bodyLarge!.copyWith(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
