// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../config/images.dart';
import '../../config/textstyle.dart';
import '../../view/home/confirm_transfer_screen.dart';
import '../../widget/custom_button.dart';

class FriendScreen extends StatefulWidget {
  const FriendScreen({super.key});

  @override
  State<FriendScreen> createState() => _FriendScreenState();
}

class _FriendScreenState extends State<FriendScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
      body: Padding(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: MediaQuery.of(context).padding.top + 25,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ListView(
                physics: const ClampingScrollPhysics(),
                children: [
                  Row(
                    children: [
                      Container(
                        height: 62,
                        width: 62,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(DefaultImages.h23),
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Transfer To",
                            style: Theme.of(
                              context,
                            ).textTheme.bodyMedium!.copyWith(
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                              color: Theme.of(context).disabledColor,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            "Arya Wijaya",
                            style: Theme.of(
                              context,
                            ).textTheme.bodyMedium!.copyWith(
                              fontWeight: FontWeight.w600,
                              fontSize: 20,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                  Text(
                    "Isi Nominal",
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      color: Theme.of(context).disabledColor,
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    keyboardType: TextInputType.number,
                    controller: TextEditingController(text: "\$275.00"),
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      fontSize: 40,
                      fontWeight: FontWeight.w600,
                    ),
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.only(left: 0, right: 0),
                      border: InputBorder.none,
                      hintText: "Enter amount",
                      hintStyle: Theme.of(
                        context,
                      ).textTheme.bodyLarge!.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: Theme.of(context).dividerColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            CustomButton(
              text: "Button",
              onTap: () {
                Get.to(
                  const ConfirmTransferScreen(),
                  transition: Transition.rightToLeft,
                );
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
