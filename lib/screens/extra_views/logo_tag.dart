import 'package:flutter/material.dart';

class LogoTag extends StatelessWidget {
  final bool isWhite;
  final bool isCompany;
  final double? width;

  const LogoTag({
    Key? key,
    this.isWhite = false,
    this.isCompany = false,
    this.width,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String imagePath;

    if (isCompany) {
      imagePath = "assets/images/arix.png"; // ← ضع صورة شركتك هنا
    } else if (isWhite) {
      imagePath = "assets/images/logo_white.jpg"; // ← شعار التطبيق الأبيض
    } else {
      imagePath = "assets/images/logo.png"; // ← الشعار العادي
    }

    return Image.asset(
      imagePath,
      width: width,
    );
  }
}
