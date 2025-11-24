import 'package:complete_cleanup/core/app_config.dart';
import 'package:flutter/material.dart';
import 'dart:io';

class NoInternetConnectionScreen extends StatelessWidget {
  const NoInternetConnectionScreen({super.key});

  static Future<bool> checkInternetConnection() async {
    try {
      // print('Check internet');
      final result = await InternetAddress.lookup('google.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } on SocketException catch (_) {
      //    print('Check internet error false');
      return false;
    }
  }

  static void showIfNoInternet(BuildContext context) async {
    print('ShowIfNoInternet');
    Navigator.pushAndRemoveUntil(
      context!,
      MaterialPageRoute(
        builder: (context) => const NoInternetConnectionScreen(),
        fullscreenDialog: true,
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final logoSize = screenHeight * 0.5; // адаптивный размер
    final logoSizeL = screenWidth * 0.35;

    return Scaffold(
      body: Container(
          width: double.infinity,
          height: double.infinity,
          padding: EdgeInsets.all(20),
          decoration: AppConfig.errorScreenDecoration,
          child: OrientationBuilder(builder: (context, orientation) {
            final isPortrait = orientation == Orientation.portrait;

            return Center(
              child: Column(
                mainAxisAlignment: isPortrait
                    ? MainAxisAlignment.center
                    : MainAxisAlignment.spaceAround,
                children: [
                  isPortrait
                      ? Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              
                              Image.asset(
                                'assets/images/popup-1.png',
                                width: logoSize,
                                height: logoSize,
                              ),
                            ],
                          ),
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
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
                              'assets/images/popup-1.png',
                              width: logoSizeL,
                              height: logoSizeL,
                            ),
                          ],
                        )
                ],
              ),
            );
          })),
    );
  }
}
