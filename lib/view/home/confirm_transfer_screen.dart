// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../config/images.dart';
import '../../config/textstyle.dart';
import '../../view/auth/success_screen.dart';
import '../../widget/custom_button.dart';

class ConfirmTransferScreen extends StatefulWidget {
  const ConfirmTransferScreen({super.key});

  @override
  State<ConfirmTransferScreen> createState() => _ConfirmTransferScreenState();
}

class _ConfirmTransferScreenState extends State<ConfirmTransferScreen> {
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
          crossAxisAlignment: CrossAxisAlignment.start,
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
                  "Confirm Transfer",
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
            Expanded(
              child: ListView(
                physics: const ClampingScrollPhysics(),
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 30),
                      Center(
                        child: Container(
                          height: 112,
                          width: 112,
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(DefaultImages.h23),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Center(
                        child: Text(
                          "Arya Wijaya ",
                          style: Theme.of(
                            context,
                          ).textTheme.bodyMedium!.copyWith(
                            fontWeight: FontWeight.w600,
                            fontSize: 24,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Center(
                        child: Text(
                          "1234-5678-2260",
                          style: Theme.of(
                            context,
                          ).textTheme.bodyMedium!.copyWith(
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                            color: Theme.of(context).disabledColor,
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),
                      Center(
                        child: CustomButton(
                          text: "\$275.00",
                          onTap: () {},
                          height: 81,
                          width: Get.width / 2,
                          fontSize: 24,
                        ),
                      ),
                      const SizedBox(height: 15),
                      Center(
                        child: Text(
                          "Transfer on Dec 2, 2022",
                          style: Theme.of(
                            context,
                          ).textTheme.bodyMedium!.copyWith(
                            fontWeight: FontWeight.w400,
                            fontSize: 16,
                            color: Theme.of(context).disabledColor,
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),
                      Text(
                        "Message",
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 18,
                        ),
                      ),
                      TextFormField(
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.only(
                            left: 0,
                            right: 0,
                          ),
                          border: UnderlineInputBorder(
                            borderSide: BorderSide(
                              color: Theme.of(
                                context,
                              ).dividerColor.withOpacity(0.5),
                            ),
                          ),
                          enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                              color: Theme.of(
                                context,
                              ).dividerColor.withOpacity(0.5),
                            ),
                          ),
                          hintText: "For your mother father eating eating",
                          hintStyle: Theme.of(
                            context,
                          ).textTheme.bodyLarge!.copyWith(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: Theme.of(context).dividerColor,
                          ),
                        ),
                      ),
                      const SizedBox(height: 50),
                    ],
                  ),
                ],
              ),
            ),
            CustomButton(
              text: "Transfer",
              onTap: () {
                Get.to(
                  const SuccessScreen(text: "Transfer Success"),
                  transition: Transition.rightToLeft,
                );
              },
              height: 64,
              bg: HexColor(AppTheme.primaryColorString!),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
