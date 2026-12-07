import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobiledev/controller/splash_controller.dart';

class SplashPage extends StatelessWidget {
  SplashPage({super.key});

  final controller = Get.put(SplashController());

  static const Color bgColor = Color(0xFF2B2B2B);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('lib/assets/pas_mobile.jpg', width: 140, height: 140),
            SizedBox(height: 24),
            Text(
              "PAS Mobile Development",
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 32),
            SizedBox(
              width: 28,
              height: 28,
              child: CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 2.5,
              ),
            )
          ],
        ),
      ),
    );
  }
}
