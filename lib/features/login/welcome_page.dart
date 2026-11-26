import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../ui/theme/appColor.dart';

import '../../core/utils/size_utils.dart';
import 'controller/login_controller.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  LoginController controller = Get.find();

  Future<void> _submit() async {
    final username = controller.emailController.text.trim();
    final password = controller.passwordController.text.trim();

    if (username.isEmpty) {
      controller.userErrorMessage.value = "Enter username";
      return;
    }
    if (password.isEmpty) {
      controller.userErrorMessage.value = "Enter password";
      return;
    }

    controller.userErrorMessage.value = '';
    await controller.loginUser();
  }

  InputDecoration _fieldDecoration({
    required String hint,
    required IconData icon,
    Widget? suffix,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: Colors.grey[400]),
      prefixIcon: Icon(icon, color: Colors.grey[400], size: 22),
      suffixIcon: suffix,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.white, width: 1.5),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.blue,
        body: Container(
          width: double.infinity,
          height: double.infinity,
          padding: EdgeInsets.all(24.h),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.blue,
                AppColors.blue,
              ],
            ),
          ),
          child: SafeArea(
            child: Column(
              children: [
                const Spacer(),
                CircleAvatar(
                  radius: 38.h,
                  backgroundColor: Colors.white,
                  child: Text(
                    '👦🏻',
                    style: TextStyle(
                      fontSize: 48.fSize,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                SizedBox(height: 16.h),
                Text(
                  'Travel and Expense',
                  style: TextStyle(
                    fontSize: 22.fSize,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Sign in with your username and password',
                  style: TextStyle(
                    color: AppColors.secondaryText,
                  ),
                ),
                SizedBox(height: 28.h),
                TextField(
                  controller: controller.emailController,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  autocorrect: false,
                  style: const TextStyle(fontSize: 14, color: Colors.black),
                  onChanged: (_) {
                    if (controller.userErrorMessage.value.isNotEmpty) {
                      controller.userErrorMessage.value = '';
                    }
                  },
                  decoration: _fieldDecoration(
                    hint: "Username",
                    icon: Icons.person_outline,
                  ),
                ),
                SizedBox(height: 14.h),
                Obx(
                  () => TextField(
                    controller: controller.passwordController,
                    obscureText: !controller.isPasswordVisible.value,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _submit(),
                    style: const TextStyle(fontSize: 14, color: Colors.black),
                    onChanged: (_) {
                      if (controller.userErrorMessage.value.isNotEmpty) {
                        controller.userErrorMessage.value = '';
                      }
                    },
                    decoration: _fieldDecoration(
                      hint: "Password",
                      icon: Icons.lock_outline,
                      suffix: IconButton(
                        icon: Icon(
                          controller.isPasswordVisible.value
                              ? Icons.visibility
                              : Icons.visibility_off,
                          color: Colors.grey,
                          size: 20,
                        ),
                        onPressed: controller.togglePasswordVisibility,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 12.h),
                Obx(
                  () => controller.userErrorMessage.value.isNotEmpty
                      ? Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            controller.userErrorMessage.value,
                            style: const TextStyle(color: Colors.white),
                          ),
                        )
                      : const SizedBox.shrink(),
                ),
                const Spacer(),
                Obx(
                  () => SizedBox(
                    height: 56.h,
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: controller.isLoading.value ? null : _submit,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: AppColors.primary,
                        disabledBackgroundColor: Colors.white70,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.w),
                        ),
                      ),
                      child: controller.isLoading.value
                          ? SizedBox(
                              height: 22,
                              width: 22,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.4,
                                color: AppColors.primary,
                              ),
                            )
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Login',
                                  style: TextStyle(fontSize: 16.fSize),
                                ),
                                SizedBox(width: 8.w),
                                const Icon(Icons.chevron_right),
                              ],
                            ),
                    ),
                  ),
                ),
                SizedBox(height: 16.h),
                Text(
                  'Version 1.0.1 • © 2025 Tekroi Pvt Ltd',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.secondaryText,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
