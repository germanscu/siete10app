import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../view/auth/onboarding_screen.dart';

class SplashController extends GetxController {
  RxInt onBoard = 0.obs;
  var scaffoldKey = GlobalKey<ScaffoldState>();
  customInit() {
    Timer(const Duration(seconds: 2), () {
      Get.off(const OnBoardingScreen(), transition: Transition.rightToLeft);
    });
  }
}
