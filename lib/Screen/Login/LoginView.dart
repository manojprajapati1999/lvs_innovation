
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:lvs_innovation/Screen/Login/LoginController.dart';
import 'package:lvs_innovation/Resources/Widgets/AppGap.dart';
import 'package:lvs_innovation/Resources/Widgets/AppTextFormField.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LoginController>(
      init: LoginController(),
      builder: (c) {
        return Scaffold(
          backgroundColor: Colors.white,
          resizeToAvoidBottomInset: false,
          body: Stack(
            children: [
              // Background Image
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 75.h,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage("assets/images/bg.png"),
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
              ),

              // Top and middle content (painted second, overlaying on top, fully clickable)
              SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 6.w),
                  child: Form(
                    key: c.formKey,
                    autovalidateMode: c.checkValidation ? AutovalidateMode.onUserInteraction : AutovalidateMode.disabled,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        AppGap.v(2.h),

                        // Alive Logo
                        Container(
                          width: 22.w,
                          height: 22.w,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.06),
                                blurRadius: 20,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Image.asset(
                              "assets/images/logo.png",
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),

                        AppGap.v(2.h),

                        // Welcome text
                        Text(
                          "Welcome back! 👋",
                          style: TextStyle(
                            fontSize: 21.sp,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF1E232C),
                            letterSpacing: -0.5,
                          ),
                        ),
                        Text(
                          "Sign in to continue your live streaming journey.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 15.sp,
                            color: const Color(0xFF6A707C),
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        AppGap.v(4.h),

                        // Email field
                        AppTextFormField(
                          controller: c.emailController,
                          currentFocusNode: c.emailFocusNode,
                          externalLabel: "Email ID or Phone Number",
                          hint: "Enter Registered Email or Phone No.",
                        ),

                        AppGap.v(1.5.h),

                        // Password field
                        AppTextFormField(
                          controller: c.passwordController,
                          currentFocusNode: c.passwordFocusNode,
                          externalLabel: "Password",
                          hint: "Enter your password",
                          obscureText: c.obscurePassword,
                          suffixIcon: Padding(
                            padding: const EdgeInsets.only(right: 8.0),
                            child: IconButton(
                              icon: Icon(
                                c.obscurePassword
                                    ? Icons.visibility_outlined
                                    : Icons.visibility_off_outlined,
                                color: const Color(0xFF7E8494),
                                size: 2.5.h,
                              ),
                              onPressed: c.toggleObscurePassword,
                            ),
                          ),
                        ),

                        AppGap.v(1.2.h),

                        // Forgot password link
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {},
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.zero,
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            child: Text(
                              "Forgot Password?",
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFF00A52E),
                                decoration: TextDecoration.underline,
                                decorationColor: const Color(0xFF00A52E),
                              ),
                            ),
                          ),
                        ),

                        AppGap.v(3.h),

                        // Login button
                        Container(
                          width: double.infinity,
                          height: 6.5.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF00A52E).withValues(alpha: 0.25),
                                blurRadius: 12,
                                offset: const Offset(0, 6),
                              ),
                            ],
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xFFCBE800), // Lime green
                                Color(0xFF00B02A), // Rich green
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                          ),
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              shadowColor: Colors.transparent,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(26),
                              ),
                            ),
                            child: Text(
                              "Login",
                              style: TextStyle(
                                fontSize: 17.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),

                        Spacer(),

                        // "or continue with" line
                        Row(
                          children: [
                            Expanded(
                              child: Divider(
                                color: Colors.white.withValues(alpha: 0.5),
                                thickness: 0.8,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 4.w),
                              child: Text(
                                "or continue with",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Divider(
                                color: Colors.white.withValues(alpha: 0.5),
                                thickness: 0.8,
                              ),
                            ),
                          ],
                        ),

                        AppGap.v(2.h),

                        // Google button
                        Container(
                          width: double.infinity,
                          height: 6.h,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(100),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.04),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: InkWell(
                            onTap: c.isGoogleLoading ? null : c.signInWithGoogle,
                            borderRadius: BorderRadius.circular(25),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: c.isGoogleLoading
                                  ? [
                                SizedBox(
                                  width: 5.w,
                                  height: 5.w,
                                  child: const CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF00A52E)),
                                  ),
                                ),
                              ]
                                  : [
                                Image.asset(
                                  "assets/images/google.png",
                                  width: 5.5.w,
                                  height: 5.5.w,
                                ),
                                AppGap.h(3.w),
                                Text(
                                  "Continue with Google",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 15.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        AppGap.v(2.h),

                        // Facebook button
                        Container(
                          width: double.infinity,
                          height: 6.h,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(100),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.04),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: InkWell(
                            onTap: () {},
                            borderRadius: BorderRadius.circular(25),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  "assets/images/facebook.png",
                                  width: 6.w,
                                  height: 6.w,
                                ),
                                AppGap.h(3.w),
                                Text(
                                  "Continue with Facebook",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 15.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        AppGap.v(3.h),

                        // Sign up text
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Don't have an account? ",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            InkWell(
                              onTap: () {},
                              child: Text(
                                "Sign Up",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.bold,
                                  decoration: TextDecoration.underline,
                                  decorationColor: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),

                        // Bottom Space
                        AppGap.v(2.h),
                        (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) ? SizedBox(height: MediaQuery.of(context).padding.bottom) : AppGap.v(3.h),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
