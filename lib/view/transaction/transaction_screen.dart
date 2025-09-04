// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../config/images.dart';
import '../../config/textstyle.dart';
import '../../controller/home_controller.dart';
import '../../view/transaction/filter_view.dart';
import '../../view/transaction/transaction_detail_screen.dart';

class TransactionScreen extends StatefulWidget {
  const TransactionScreen({super.key});

  @override
  State<TransactionScreen> createState() => _TransactionScreenState();
}

class _TransactionScreenState extends State<TransactionScreen> {
  final homeController = Get.put(HomeController());
  var scaffoldKey = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      body: Container(
        height: Get.height,
        width: Get.width,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(DefaultImages.topup),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.only(
            top: MediaQuery.of(context).padding.top + 15,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20),
                child: Row(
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
                          color: HexColor(AppTheme.whiteColorString!),
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                    Text(
                      "Transaction History",
                      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                        color: HexColor(AppTheme.whiteColorString!),
                      ),
                    ),
                    SizedBox(
                      height: 14,
                      width: 16,
                      child: SvgPicture.asset(
                        DefaultImages.back,
                        color: Colors.transparent,
                        fit: BoxFit.fill,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Fill in the fields below cam\nphone to scan",
                      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        fontSize: 18,
                        fontWeight: FontWeight.w400,
                        color: HexColor(AppTheme.whiteColorString!),
                        height: 1.6,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        scaffoldKey.currentState!.showBottomSheet(
                          backgroundColor: Colors.transparent,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(30),
                              topRight: Radius.circular(30),
                            ),
                          ),
                          (context) => const FilterView(),
                        );
                      },
                      child: Container(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: HexColor(
                            AppTheme.whiteColorString!,
                          ).withOpacity(0.5),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: SvgPicture.asset(DefaultImages.filter),
                        ),
                      ),
                    ),
                  ],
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
                    padding: const EdgeInsets.only(
                      left: 20,
                      right: 20,
                      top: 20,
                    ),
                    child: Column(
                      children: [
                        Obx(
                          () => Row(
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    homeController.thisWeek.value = true;
                                  },
                                  child: Container(
                                    height: 52,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(999),
                                      color:
                                          homeController.thisWeek.value == true
                                              ? HexColor(
                                                AppTheme.primaryColorString!,
                                              )
                                              : Colors.transparent,
                                    ),
                                    child: Center(
                                      child: Text(
                                        "This Week",
                                        style: Theme.of(
                                          context,
                                        ).textTheme.bodyLarge!.copyWith(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          color:
                                              homeController.thisWeek.value ==
                                                      true
                                                  ? HexColor(
                                                    AppTheme.whiteColorString!,
                                                  )
                                                  : Theme.of(
                                                    context,
                                                  ).disabledColor,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    homeController.thisWeek.value = false;
                                  },
                                  child: Container(
                                    height: 52,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(999),
                                      color:
                                          homeController.thisWeek.value == false
                                              ? HexColor(
                                                AppTheme.primaryColorString!,
                                              )
                                              : Colors.transparent,
                                    ),
                                    child: Center(
                                      child: Text(
                                        "This Month",
                                        style: Theme.of(
                                          context,
                                        ).textTheme.bodyLarge!.copyWith(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          color:
                                              homeController.thisWeek.value ==
                                                      false
                                                  ? HexColor(
                                                    AppTheme.whiteColorString!,
                                                  )
                                                  : Theme.of(
                                                    context,
                                                  ).disabledColor,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: ListView.builder(
                            physics: const ClampingScrollPhysics(),
                            itemCount: 7,
                            itemBuilder: (BuildContext context, int index) {
                              return GestureDetector(
                                onTap: () {
                                  Get.to(
                                    const TransactionDetailScreen(),
                                    transition: Transition.rightToLeft,
                                  );
                                },
                                child: Padding(
                                  padding: const EdgeInsets.only(bottom: 20),
                                  child: Container(
                                    height: 90,
                                    width: Get.width,
                                    decoration: BoxDecoration(
                                      color:
                                          AppTheme.isLightTheme == true
                                              ? HexColor('#FBFCFF')
                                              : HexColor('#23252E'),
                                      borderRadius: BorderRadius.circular(20),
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
                                              borderRadius:
                                                  BorderRadius.circular(15),
                                            ),
                                            child: Padding(
                                              padding: const EdgeInsets.all(
                                                6.0,
                                              ),
                                              child: Image.asset(
                                                DefaultImages.h28,
                                              ),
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
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodyMedium!
                                                      .copyWith(
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: 14,
                                                      ),
                                                ),
                                                const SizedBox(height: 7),
                                                Text(
                                                  "Today",
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodyMedium!
                                                      .copyWith(
                                                        fontWeight:
                                                            FontWeight.w400,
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
                              );
                            },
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
      ),
    );
  }
}
