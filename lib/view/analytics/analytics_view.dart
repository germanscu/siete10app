// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../config/images.dart';
import '../../config/textstyle.dart';

class AnalyticsView extends StatefulWidget {
  const AnalyticsView({super.key});

  @override
  State<AnalyticsView> createState() => _AnalyticsViewState();
}

class _AnalyticsViewState extends State<AnalyticsView> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: MediaQuery.of(context).padding.top + 15),
        Center(
          child: Text(
            "Statistic",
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
                  Padding(
                    padding: const EdgeInsets.only(left: 20, right: 20),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Total Balance ",
                                style: Theme.of(
                                  context,
                                ).textTheme.bodyMedium!.copyWith(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16,
                                  color: Theme.of(context).disabledColor,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                "\$12,549.00",
                                style: Theme.of(
                                  context,
                                ).textTheme.bodyMedium!.copyWith(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 20,
                                ),
                              ),
                            ],
                          ),
                        ),
                        CircleAvatar(
                          radius: 14,
                          backgroundColor: HexColor(
                            AppTheme.primaryColorString!,
                          ),
                          child: Center(
                            child: Text(
                              "D",
                              style: Theme.of(
                                context,
                              ).textTheme.bodyMedium!.copyWith(
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                                color: HexColor(AppTheme.whiteColorString!),
                              ),
                            ),
                          ),
                        ),
                        for (var i = 0; i < 3; i++)
                          Padding(
                            padding: const EdgeInsets.only(left: 12),
                            child: Text(
                              i == 0
                                  ? "W"
                                  : i == 1
                                  ? "M"
                                  : "Y",
                              style: Theme.of(
                                context,
                              ).textTheme.bodyMedium!.copyWith(
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                                color: Theme.of(context).disabledColor,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 20,
                      right: 20,
                      bottom: 30,
                    ),
                    child: Container(
                      height: 181,
                      width: Get.width,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(DefaultImages.h39),
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 20,
                      right: 20,
                      bottom: 30,
                    ),
                    child: Container(
                      height: 80,
                      width: Get.width,
                      decoration: BoxDecoration(
                        color:
                            AppTheme.isLightTheme == true
                                ? Theme.of(context).appBarTheme.backgroundColor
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
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Row(
                            children: [
                              SizedBox(
                                height: 40,
                                width: 40,
                                child: SvgPicture.asset(
                                  DefaultImages.h29,
                                  fit: BoxFit.fill,
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "\$5,440",
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodyMedium!.copyWith(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    "Income",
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
                            ],
                          ),
                          Container(
                            height: 44,
                            width: 1.3,
                            color: Theme.of(
                              context,
                            ).disabledColor.withOpacity(0.5),
                          ),
                          Row(
                            children: [
                              SizedBox(
                                height: 40,
                                width: 40,
                                child: SvgPicture.asset(
                                  DefaultImages.h34,
                                  fit: BoxFit.fill,
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "\$2,209",
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodyMedium!.copyWith(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    "Outcome",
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
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 20,
                      right: 20,
                      bottom: 30,
                    ),
                    child: Container(
                      height: 150,
                      width: Get.width,
                      decoration: BoxDecoration(
                        color:
                            AppTheme.isLightTheme == true
                                ? Theme.of(context).appBarTheme.backgroundColor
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
                      child: Row(
                        children: [
                          Expanded(
                            child: Container(
                              height: Get.height,
                              width: Get.width,
                              decoration: const BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(DefaultImages.h35),
                                  fit: BoxFit.fill,
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.only(
                                  left: 20,
                                  right: 20,
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Make Finance\nMore Efficient",
                                      style: Theme.of(
                                        context,
                                      ).textTheme.bodyMedium!.copyWith(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 16,
                                        color: HexColor(
                                          AppTheme.whiteColorString!,
                                        ),
                                        height: 1.4,
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    Container(
                                      height: 46,
                                      width: Get.width / 3.7,
                                      decoration: BoxDecoration(
                                        borderRadius: const BorderRadius.only(
                                          topLeft: Radius.circular(14),
                                          bottomLeft: Radius.circular(14),
                                          topRight: Radius.circular(10),
                                          bottomRight: Radius.circular(22),
                                        ),
                                        color: HexColor(
                                          AppTheme.secondaryColorString!,
                                        ),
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
                                          "See All",
                                          style: Theme.of(
                                            context,
                                          ).textTheme.bodyMedium!.copyWith(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 16,
                                            color: HexColor(
                                              AppTheme.whiteColorString!,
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
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  height: 92,
                                  width: 92,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage(
                                        AppTheme.isLightTheme == true
                                            ? DefaultImages.h26
                                            : DefaultImages.h26Dark,
                                      ),
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 15),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    CircleAvatar(
                                      radius: 4,
                                      backgroundColor: HexColor(
                                        AppTheme.secondaryColorString!,
                                      ),
                                    ),
                                    const SizedBox(width: 3),
                                    Text(
                                      "Outcome",
                                      style: Theme.of(
                                        context,
                                      ).textTheme.bodyMedium!.copyWith(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 9,
                                      ),
                                    ),
                                    const SizedBox(width: 15),
                                    CircleAvatar(
                                      radius: 4,
                                      backgroundColor: HexColor(
                                        AppTheme.primaryColorString!,
                                      ),
                                    ),
                                    const SizedBox(width: 3),
                                    Text(
                                      "Income",
                                      style: Theme.of(
                                        context,
                                      ).textTheme.bodyMedium!.copyWith(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 9,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
