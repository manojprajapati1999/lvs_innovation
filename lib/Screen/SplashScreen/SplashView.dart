
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lvs_innovation/Resources/Animations/ZoomoutWithOpacity.dart';
import 'package:lvs_innovation/Resources/Widgets/AppGap.dart';
import 'package:lvs_innovation/Screen/Login/LoginView.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {

  @override
  void initState() {
    super.initState();
    onInit();
  }

  Future<void> onInit() async {
    await Future.delayed(const Duration(seconds: 3));
    Get.off(() => const LoginView(),
      transition: Transition.rightToLeftWithFade,
      duration: const Duration(milliseconds: 250),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Logo
          Expanded(
            child: Center(
              child: ZoomOutWithOpacityWidget(
                duration: const Duration(milliseconds: 1500),
                child: Image.asset(
                  "assets/images/logo.png",
                  scale: 2.5,
                ),
              ),
            ),
          ),

          // Powered By
          const Text(
            "Powered By :",
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),

          // LVS Innovation Pvt. Ltd.
          const Text(
            "LVS Innovation Pvt. Ltd.",
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),

          // Bottom Space
          const AppGap.v(10),
          SizedBox(height: (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) ? MediaQuery.of(context).padding.bottom : 0.0),
        ],
      ),
    );
  }
}
