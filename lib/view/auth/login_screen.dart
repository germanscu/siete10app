// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../config/images.dart';
import '../../config/textstyle.dart';
import '../../controller/splash_controller.dart';
import '../../view/auth/forgot_dialog.dart';
import '../../view/auth/signup_screen.dart';
import '../../view/tab_screen.dart';
import '../../widget/custom_button.dart';
import '../../widget/custom_textfiled.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final splashController = Get.put(SplashController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: splashController.scaffoldKey,
      backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
      body: ListView(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          bottom: 20,
          top: MediaQuery.of(context).padding.top + 20,
        ),
        physics: const ClampingScrollPhysics(),
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 80,
                width: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  image: const DecorationImage(
                    image: AssetImage(DefaultImages.appIcon),
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "Welcome to\nWalley App",
                style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  fontSize: 24,
                  height: 1.4,
                  fontWeight: FontWeight.w700,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              CustomTextField(
                label: "Name",
                hintText: "Enter name",
                textEditingController: TextEditingController(),
                prefix: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: HexColor(
                        AppTheme.primaryColorString!,
                      ).withOpacity(0.1),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: SvgPicture.asset(DefaultImages.profile),
                    ),
                  ),
                ),
                sufix: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Container(
                    height: 34,
                    width: 34,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: HexColor(
                        AppTheme.primaryColorString!,
                      ).withOpacity(0.1),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: SvgPicture.asset(DefaultImages.check),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              CustomTextField(
                label: "Email",
                hintText: "Enter email",
                textEditingController: TextEditingController(),
                prefix: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: HexColor(
                        AppTheme.primaryColorString!,
                      ).withOpacity(0.1),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: SvgPicture.asset(DefaultImages.message),
                    ),
                  ),
                ),
                sufix: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Container(
                    height: 34,
                    width: 34,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: HexColor(
                        AppTheme.primaryColorString!,
                      ).withOpacity(0.1),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: SvgPicture.asset(DefaultImages.check),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              CustomTextField(
                label: "Password",
                hintText: "Enter your password",
                textEditingController: TextEditingController(),
                prefix: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: HexColor(
                        AppTheme.primaryColorString!,
                      ).withOpacity(0.1),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SvgPicture.asset(
                        DefaultImages.lock,
                        color: HexColor(
                          AppTheme.primaryColorString!,
                        ).withOpacity(0.6),
                      ),
                    ),
                  ),
                ),
                sufix: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: SvgPicture.asset(
                    DefaultImages.eye,
                    color: Theme.of(context).dividerColor,
                  ),
                ),
              ),
              const SizedBox(height: 15),
              CustomTextField(
                label: "Password",
                hintText: "Enter your password",
                textEditingController: TextEditingController(),
                prefix: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: HexColor(
                        AppTheme.primaryColorString!,
                      ).withOpacity(0.1),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SvgPicture.asset(
                        DefaultImages.lock,
                        color: HexColor(
                          AppTheme.primaryColorString!,
                        ).withOpacity(0.6),
                      ),
                    ),
                  ),
                ),
                sufix: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: SvgPicture.asset(
                    DefaultImages.eye,
                    color: Theme.of(context).dividerColor,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              GestureDetector(
                onTap: () {
                  splashController.scaffoldKey.currentState!.showBottomSheet(
                    backgroundColor:
                        Theme.of(context).appBarTheme.backgroundColor,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(30),
                        topRight: Radius.circular(30),
                      ),
                    ),
                    elevation: 6,
                    (context) => const ForgotDialog(),
                  );
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      "Forgot password",
                      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: HexColor(AppTheme.primaryColorString!),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              CustomButton(
                text: "Log In",
                onTap: () {
                  Get.offAll(
                    const TabScreen(),
                    transition: Transition.rightToLeft,
                  );
                },
                bg: HexColor(AppTheme.primaryColorString!),
                height: 64,
                width: Get.width,
              ),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: () {
                  Get.to(
                    const SignupScreen(),
                    transition: Transition.rightToLeft,
                  );
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don’t have an account?",
                      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      " Sign up",
                      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: HexColor(AppTheme.primaryColorString!),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
