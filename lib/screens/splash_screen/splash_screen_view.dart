import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:untitled/screens/splash_screen/splash_controller.dart';
import 'package:untitled/utilities/const.dart';

import '../extra_views/logo_tag.dart';

class SplashScreenView extends StatelessWidget {
  const SplashScreenView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final _ = Get.put(SplashController());
    return Scaffold(
      body: Container(
        color: cBlack,
        width: double.infinity,
        height: double.infinity,
        child: Column(
          children: [
            const Spacer(), // يدفش شعار التطبيق للوسط

            LogoTag(
              isWhite: true,
              width: Get.width / 2,
            ),

            const Spacer(), // يدفش اللي بعده لأسفل الشاشة

            Padding(
              padding: const EdgeInsets.only(bottom: 30), // مسافة من الأسفل
              child: LogoTag(
                isCompany: true, // شعار شركتك
                width: Get.width / 3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
