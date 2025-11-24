import 'dart:ui';

import 'package:flutter/cupertino.dart';

class AppConfig {
  static const String appsFlyerDevKey = 'XTH6nywWpUvK5aEj9WeNeb';
  static const String appsFlyerAppId = '6755593912'; // Для iOS'
  static const String bundleId = 'com.runjump.completecleanup'; // Для iOS'
  static const String locale = 'en'; // Для iOS'
  static const String os = 'iOS'; // Для iOS'
  static const String endpoint = 'https://completeclleanup.com'; // Для iOS'
  static const String firebaseProjectId = 'complete-cleanup'; // Для iOS'

//UI Settings
// Splash Screen
  static const Decoration splashDecoration = const BoxDecoration(
    image: DecorationImage(
        image: AssetImage('assets/images/back-0.png'), fit: BoxFit.cover),
    gradient: AppConfig.splashGradient,
  );

  static Widget buildLogoSection(
      bool isPortrait, double logoSize, double logoSizeL, String assetPath) {
    if (isPortrait) {
      return Expanded(
        child: Column(
          children: [
            Image.asset(
              AppConfig.logoPath,
              width: logoSize,
              height: logoSize,
            ),
            // const Spacer(),
            Image.asset(
              assetPath,
              width: logoSizeL,
              height: logoSizeL,
            ),
          ],
        ),
      );
    } else {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppConfig.logoPath),
                fit: BoxFit.cover,
              ),
            ),
            width: logoSizeL,
            height: logoSizeL,
          ),
          Image.asset(
            assetPath,
            width: logoSizeL,
            height: logoSizeL,
          ),
        ],
      );
    }
  }

  static const Gradient splashGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF30225C),
      Color(0xFF150B34),
    ],
  );
  static const Color loadingTextColor = Color(0xFFFFFFFF);
  static const Color spinerColor = Color(0xFCFFFFFF);
// Push Request Screen Settings

  static const Decoration pushRequestDecoration = const BoxDecoration(
    image: DecorationImage(
        image: AssetImage('assets/images/back-0.png'), fit: BoxFit.cover),
    gradient: AppConfig.pushRequestFadeGradient,
  );

  static const Gradient pushRequestGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF30225C),
      Color(0xFF150B34),
    ],
  );
  static const Gradient pushRequestFadeGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0x00000000),
      // Color.fromARGB(50, 23, 32, 59),
      Color.fromARGB(200, 23, 32, 59),
      Color.fromARGB(220, 23, 32, 59),
      Color.fromARGB(255, 23, 32, 59),
    ],
  );
  static const Color titleTextColor = Color(0xFFFFFFFF);
  static const Color subtitleTextColor = Color(0x80FDFDFD);

  static const Color yesButtonColor = Color(0xFFFFB200);
  static const Color yesButtonShadowColor = Color(0xA3D1710B);
  static const Color yesButtonTextColor = Color(0xFFFFFFFF);
  static const Color skipTextColor = Color(0x7DF9F9F9);

  // Путь к логотипу, если не находит добавить в pubspec.yaml
  static const String logoPath = 'assets/images/Logo.png';

  // экран ошибки подключения интернета
  // Splash Screen
  static const Decoration errorScreenDecoration = const BoxDecoration(
    image: DecorationImage(
        image: AssetImage('assets/images/back-0.png'), fit: BoxFit.cover),
    gradient: AppConfig.errorScreenGradient,
  );

  static const Gradient errorScreenGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF30225C),
      Color(0xFF150B34),
    ],
  );
  static const Color errorScreenTextColor = Color(0xFFFFFFFF);
  static const Color errorScreenIconColor = Color(0xFCFFFFFF);

// экран загрузки WebGL
  static String webGLEndpoint =
      'https://play.unity.com/api/v1/games/game/87f46c7c-9db6-45ee-80f5-7f00abb0a924/build/latest/frame';

  static const Decoration webGLLoadingDecoration = const BoxDecoration(
     image: DecorationImage(
        image: AssetImage('assets/images/back-0.png'), fit: BoxFit.cover),
    gradient: AppConfig.splashGradient,
  );
  static const String webGLLoadingLogoPath = 'assets/images/Logo.png';
  static const Gradient webGLLoadingGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF30225C),
      Color(0xFF150B34),
    ],
  );
  static const Color webGLLoadingTextColor = Color(0xFFFFFFFF);
  static const Color webGLSpinerColor = Color(0xFCFFFFFF);
}
