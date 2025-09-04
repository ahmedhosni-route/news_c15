import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:news_c15/core/theme/app_colors.dart';
import 'package:news_c15/modules/news/pages/home_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: ElasticIn(
                duration: Duration(seconds: 2),
                child: Center(
                  child: Image.asset("assets/logo/app_logo.png"),
                ),
              ),
            ),
            Center(
              child: FadeInUpBig(
                  delay: Duration(seconds: 2),
                  onFinish: (direction) {
                    Navigator.pushReplacement(context, MaterialPageRoute(
                      builder: (context) {
                        return HomeScreen();
                      },
                    ));
                  },
                  child: Image.asset(
                    "assets/logo/route_logo.png",
                    height: 80,
                  )),
            ),
          ],
        ),
      ),
    );
  }
}
