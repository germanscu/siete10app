// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../config/images.dart';
import '../../config/textstyle.dart';
import '../../widget/custom_button.dart';
import '../../widget/custom_textfiled.dart';

class FilterView extends StatefulWidget {
  const FilterView({super.key});

  @override
  State<FilterView> createState() => _FilterViewState();
}

class _FilterViewState extends State<FilterView> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: Get.height / 1.3,
      width: Get.width,
      decoration: BoxDecoration(
        color: Theme.of(context).appBarTheme.backgroundColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Icon(
                    Icons.close,
                    color: Theme.of(context).dividerColor,
                    size: 30,
                  ),
                ),
                Text(
                  "Filters",
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  "Reset",
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: HexColor(AppTheme.secondaryColorString!),
                  ),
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
                      const SizedBox(height: 30),
                      Text(
                        "Categories",
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: Theme.of(context).dividerColor,
                        ),
                      ),
                      UnderlineTextField(
                        text: "Enter Entertaiment",
                        controller: TextEditingController(text: "Entertaiment"),
                        sufix: SizedBox(
                          height: 18,
                          width: 18,
                          child: Padding(
                            padding: const EdgeInsets.all(18.0),
                            child: SvgPicture.asset(DefaultImages.drop),
                          ),
                        ),
                        contentPadding: const EdgeInsets.only(top: 15),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        "Dates",
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: Theme.of(context).dividerColor,
                        ),
                      ),
                      UnderlineTextField(
                        text: "Enter date",
                        controller: TextEditingController(text: "11 Aug 2022"),
                        sufix: SizedBox(
                          height: 18,
                          width: 18,
                          child: Padding(
                            padding: const EdgeInsets.all(13.0),
                            child: SvgPicture.asset(DefaultImages.t3),
                          ),
                        ),
                        contentPadding: const EdgeInsets.only(top: 15),
                      ),
                      const SizedBox(height: 30),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Payment Type",
                            style: Theme.of(
                              context,
                            ).textTheme.bodyLarge!.copyWith(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              color: Theme.of(context).dividerColor,
                            ),
                          ),
                          Text(
                            "\$10 - \$100",
                            style: Theme.of(
                              context,
                            ).textTheme.bodyLarge!.copyWith(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: HexColor(AppTheme.primaryColorString!),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 30),
                      SizedBox(
                        height: 35,
                        width: Get.width,
                        child: SvgPicture.asset(
                          AppTheme.isLightTheme == true
                              ? DefaultImages.t2
                              : DefaultImages.t2Dark,
                          fit: BoxFit.fill,
                        ),
                      ),
                      const SizedBox(height: 30),
                      Text(
                        "Payment Type",
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: Theme.of(context).dividerColor,
                        ),
                      ),
                      UnderlineTextField(
                        text: "Enter Payment Type",
                        controller: TextEditingController(text: "Credit Card"),
                        sufix: SizedBox(
                          height: 18,
                          width: 18,
                          child: Padding(
                            padding: const EdgeInsets.all(18.0),
                            child: SvgPicture.asset(DefaultImages.drop),
                          ),
                        ),
                        contentPadding: const EdgeInsets.only(top: 15),
                      ),
                      const SizedBox(height: 30),
                    ],
                  ),
                ],
              ),
            ),
            CustomButton(
              text: "Apply Filter",
              onTap: () {
                Navigator.pop(context);
              },
              height: 64,
              bg: HexColor(AppTheme.primaryColorString!),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
