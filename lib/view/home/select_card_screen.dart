// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../config/images.dart';
import '../../config/textstyle.dart';
import '../../view/home/qr_request_screen.dart';
import '../../view/home/topup_screen.dart';
import '../../view/home/transfer_screen.dart';

class SelectCardScreen extends StatefulWidget {
  final String text;
  const SelectCardScreen({super.key, required this.text});

  @override
  State<SelectCardScreen> createState() => _SelectCardScreenState();
}

class _SelectCardScreenState extends State<SelectCardScreen> {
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
                  "Select Card",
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
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Select Card for ${widget.text}",
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).dividerColor,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    if (widget.text == "Transfer") {
                      Get.to(
                        const TransferScreen(),
                        transition: Transition.rightToLeft,
                      );
                    } else if (widget.text == "Request") {
                      Get.to(
                        const QrRequestScreen(),
                        transition: Transition.rightToLeft,
                      );
                    } else if (widget.text == "Top Up") {
                      Get.to(
                        const TopupScreen(),
                        transition: Transition.rightToLeft,
                      );
                    }
                  },
                  child: CircleAvatar(
                    radius: 18,
                    backgroundColor: HexColor(AppTheme.secondaryColorString!),
                    child: Icon(
                      Icons.add,
                      color: HexColor(AppTheme.whiteColorString!),
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: ListView.builder(
                itemCount: 3,
                padding: const EdgeInsets.only(bottom: 20, top: 20),
                physics: const ClampingScrollPhysics(),
                itemBuilder: (BuildContext context, int index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Container(
                      height: 208,
                      width: Get.width,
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
          ],
        ),
      ),
    );
  }
}
