
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:lvs_innovation/Screen/Dashboard/DashboardView.dart';

class LoginController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  
  final FocusNode emailFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();
  
  bool obscurePassword = true;
  bool checkValidation = false;
  bool isGoogleLoading = false;

  // Toggle password visibility
  void toggleObscurePassword() {
    obscurePassword = !obscurePassword;
    update();
  }

  // Google Sign-In logic
  Future<void> signInWithGoogle() async {
    isGoogleLoading = true;
    update();
    try {
      // Initialize the sign-in instance
      await GoogleSignIn.instance.initialize();

      // Trigger the interactive sign-in flow
      final GoogleSignInAccount googleUser = await GoogleSignIn.instance.authenticate();

      // authentication tokens (ID token)
      final GoogleSignInAuthentication googleAuth = googleUser.authentication;

      // Create a credential using the ID token (sufficient for Firebase Google Auth)
      final AuthCredential credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      // Sign in to Firebase Auth using the credential
      UserCredential userCredential = await FirebaseAuth.instance.signInWithCredential(credential);

      // Success Snack bar
      Get.snackbar(
        "Success",
        "Successfully signed in as ${userCredential.user?.displayName}!",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green.withValues(alpha: 0.8),
        colorText: Colors.white,
      );

      // Navigate to dashboard
      Get.offAll(() => const DashboardView());
    } catch (e) {
      debugPrint("Error signing in with Google: $e");
      Get.snackbar(
        "Authentication Error",
        "Failed to sign in with Google: $e",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red.withValues(alpha: 0.8),
        colorText: Colors.white,
      );
    } finally {
      isGoogleLoading = false;
      update();
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
    super.onClose();
  }
}
