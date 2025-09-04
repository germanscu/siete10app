// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../config/images.dart';
import '../../config/textstyle.dart';
import '../../widget/custom_textfiled.dart';

class TransactionDetailScreen extends StatefulWidget {
  const TransactionDetailScreen({super.key});

  @override
  State<TransactionDetailScreen> createState() =>
      _TransactionDetailScreenState();
}

class _TransactionDetailScreenState extends State<TransactionDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
      body: Padding(
        padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top + 15),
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
                        color: Theme.of(context).dividerColor,
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                  Text(
                    "Transaction Detail",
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
            ),
            const SizedBox(height: 20),
            Center(
              child: Container(
                height: 80,
                width: 80,
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: HexColor('#C4C4C4').withOpacity(0.1),
                      blurRadius: 2,
                      spreadRadius: 1.5,
                      blurStyle: BlurStyle.outer,
                    ),
                  ],
                  color:
                      AppTheme.isLightTheme == true
                          ? HexColor('#FBFCFF')
                          : HexColor("#23252E"),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset(DefaultImages.h28),
                ),
              ),
            ),
            const SizedBox(height: 15),
            Center(
              child: Text(
                "Food for Lunch",
                style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Center(
              child: Text(
                "28 Jun 2022",
                style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Theme.of(context).dividerColor,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: 18,
                  width: 18,
                  child: SvgPicture.asset(DefaultImages.t1),
                ),
                Text(
                  "  Completed",
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: HexColor('#4CCD78'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
            Expanded(
              child: Container(
                width: Get.width,
                color:
                    AppTheme.isLightTheme == true
                        ? Theme.of(context).appBarTheme.backgroundColor
                        : HexColor('#23252E'),
                child: ListView(
                  padding: const EdgeInsets.only(left: 20, right: 20),
                  physics: const ClampingScrollPhysics(),
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 15),
                        Text(
                          "No. Refrensi",
                          style: Theme.of(
                            context,
                          ).textTheme.bodyLarge!.copyWith(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: Theme.of(context).dividerColor,
                          ),
                        ),
                        UnderlineTextField(
                          text: "Enter No. Refrensi",
                          controller: TextEditingController(
                            text: "SPR-12669290446",
                          ),
                        ),
                        const SizedBox(height: 25),
                        Text(
                          "Payment",
                          style: Theme.of(
                            context,
                          ).textTheme.bodyLarge!.copyWith(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: Theme.of(context).dividerColor,
                          ),
                        ),
                        UnderlineTextField(
                          text: "Enter payment",
                          controller: TextEditingController(
                            text: "Credit Card",
                          ),
                          sufix: Padding(
                            padding: const EdgeInsets.only(top: 16),
                            child: Text(
                              "-\$240.00",
                              style: Theme.of(
                                context,
                              ).textTheme.bodyLarge!.copyWith(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: HexColor(AppTheme.primaryColorString!),
                              ),
                            ),
                          ),
                          contentPadding: const EdgeInsets.only(top: 14),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                    Text(
                      "Detail Payment",
                      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: HexColor(AppTheme.primaryColorString!),
                      ),
                    ),
                    const SizedBox(height: 20),
                    row(
                      "Price",
                      "230.00",
                      Theme.of(context).dividerColor,
                      FontWeight.w400,
                    ),
                    const SizedBox(height: 15),
                    row(
                      "Tax",
                      "10.00",
                      Theme.of(context).dividerColor,
                      FontWeight.w400,
                    ),
                    const SizedBox(height: 15),
                    row(
                      "Total Price",
                      "240.00",
                      Theme.of(context).textTheme.bodyLarge!.color,
                      FontWeight.w500,
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget row(String text1, String text2, Color? color, FontWeight? weight) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          text1,
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(
            fontSize: 16,
            fontWeight: weight,
            color: color ?? Theme.of(context).dividerColor,
          ),
        ),
        Text(
          text2,
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(
            fontSize: 16,
            fontWeight: weight,
            color: color ?? Theme.of(context).dividerColor,
          ),
        ),
      ],
    );
  }
}
