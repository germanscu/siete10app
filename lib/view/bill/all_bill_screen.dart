// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../config/images.dart';
import '../../config/textstyle.dart';
import '../../view/bill/bill_detail_screen.dart';

class AllBillScreen extends StatefulWidget {
  const AllBillScreen({super.key});

  @override
  State<AllBillScreen> createState() => _AllBillScreenState();
}

class _AllBillScreenState extends State<AllBillScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                  "All Bill Pay",
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(
                  height: 28,
                  width: 28,
                  child: SvgPicture.asset(
                    DefaultImages.h33,
                    color: Colors.transparent,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.builder(
                itemCount: 9,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 20,
                  crossAxisSpacing: 20,
                  childAspectRatio: 0.75,
                ),
                itemBuilder: (BuildContext context, int i) {
                  return GestureDetector(
                    onTap: () {
                      Get.to(
                        const BillDetailScreen(),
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
                              borderRadius: BorderRadius.circular(21.92),
                              color:
                                  i == 0 || i == 3 || i == 6
                                      ? HexColor(AppTheme.primaryColorString!)
                                      : i == 1 || i == 4 || i == 7
                                      ? HexColor('#5BCBEF')
                                      : HexColor(
                                        AppTheme.secondaryColorString!,
                                      ),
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
                                    : i == 3
                                    ? DefaultImages.b2
                                    : i == 4
                                    ? DefaultImages.b6
                                    : i == 5
                                    ? DefaultImages.b7
                                    : i == 6
                                    ? DefaultImages.b3
                                    : i == 7
                                    ? DefaultImages.b8
                                    : DefaultImages.b9,
                                color: HexColor(AppTheme.whiteColorString!),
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
                                : i == 3
                                ? "Television"
                                : i == 4
                                ? "Education"
                                : i == 5
                                ? "Gas"
                                : i == 6
                                ? "Shopping"
                                : i == 7
                                ? "Land Line"
                                : "Application",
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
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
