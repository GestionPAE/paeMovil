// ignore_for_file: file_names

import 'package:animate_do/animate_do.dart';

import 'package:flutter/material.dart';

import 'package:tbib_splash_screen/splash_screen.dart';
import 'package:tbib_splash_screen/splash_screen_view.dart';

import '../pages/LoginPages.dart';
import '../services/splas.dart';

class SplashScreenPage extends StatelessWidget {
  // @override
  // Widget build(BuildContext context) {
  //   return SplashScreenView(
  //     text: 'Más Profesional, más humano.',
  //     navigateRoute: FadeInLeft(child: HomePages()),
  //     duration: 1000000,
  //     imageSize: 160,
  //     imageSrc: "img/logo.png",
  //     textType: TextType.NormalText,
  //     textStyle: TextStyle(fontSize: 25.0, color: Color(0xff2B4680)),
  //   );
  // }

  // @override
  // Widget build(BuildContext context) {
  //   return EasySplashScreen(
  //     logo: Image(image: AssetImage('img/logo.png')),
  //     logoWidth: 140,
  // title: Text(
  //   "Más Profesional, más humano.",
  //   style: TextStyle(
  //       fontSize: 25,
  //       fontWeight: FontWeight.bold,
  //       color: Color(0xff2B4680)),
  // ),
  //     backgroundColor: Colors.grey.shade400,
  //     showLoader: true,
  //     loadingText: Text("Loading..."),
  //     navigator: HomePages(),
  //     durationInSeconds: 30,
  //   );
  @override
  Widget build(BuildContext context) {
    return Splas(
        navigateRoute: FadeIn(child: LoginPages()),
        duration: const Duration(milliseconds: 5000),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FadeIn(
              duration: const Duration(milliseconds: 3000),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                margin: const EdgeInsets.only(bottom: 25),
                child: const Image(image: AssetImage('img/logo.png')),
              ),
            ),
          ],
        ));
  }
}
