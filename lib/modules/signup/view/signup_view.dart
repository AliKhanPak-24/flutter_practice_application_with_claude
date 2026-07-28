import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import '../../../core/global_widgets/custom_button.dart';
import '../../../core/global_widgets/custom_text_field.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_text_style.dart';
import '../../../routes/app_routes.dart';
import '../controller/signup_controller.dart';

class SignupView extends StatelessWidget {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller =
        Get.isRegistered<SignupController>() ? Get.find<SignupController>() : Get.put(SignupController());

    return Scaffold(
      backgroundColor: AppColors.scaffoldColor,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Form(
              key: controller.formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('Create Account', style: AppTextStyle.textStyleLargeBold, textAlign: TextAlign.center),
                  const SizedBox(height: 8),
                  Text('Sign up to get started', style: AppTextStyle.textStyleSmallNormal, textAlign: TextAlign.center),
                  const SizedBox(height: 32),
                  CustomTextField(
                    title: 'Name',
                    hintText: 'Your name',
                    controller: controller.nameController,
                    validator: controller.validateName,
                    textInputAction: TextInputAction.next,
                  ),
                  const SizedBox(height: 16),
                  CustomTextField(
                    title: 'Email',
                    hintText: 'you@example.com',
                    controller: controller.emailController,
                    keyboardType: TextInputType.emailAddress,
                    validator: controller.validateEmail,
                    textInputAction: TextInputAction.next,
                  ),
                  const SizedBox(height: 16),
                  Obx(
                    () => CustomTextField(
                      title: 'Password',
                      hintText: 'Create a password',
                      controller: controller.passwordController,
                      obscureText: controller.isObscure.value,
                      validator: controller.validatePassword,
                      textInputAction: TextInputAction.next,
                      suffixIcon: IconButton(
                        icon: Icon(controller.isObscure.value ? Icons.visibility_off : Icons.visibility),
                        onPressed: controller.toggleObscure,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Obx(
                    () => CustomTextField(
                      title: 'Confirm Password',
                      hintText: 'Re-enter your password',
                      controller: controller.confirmPasswordController,
                      obscureText: controller.isConfirmObscure.value,
                      validator: controller.validateConfirmPassword,
                      textInputAction: TextInputAction.done,
                      suffixIcon: IconButton(
                        icon: Icon(controller.isConfirmObscure.value ? Icons.visibility_off : Icons.visibility),
                        onPressed: controller.toggleConfirmObscure,
                      ),
                      onSubmitted: (_) => controller.submit(context),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Obx(
                    () => CustomButton(
                      title: controller.isLoading.value == SignupLoadingType.submitting
                          ? 'Creating account...'
                          : 'Create Account',
                      onPressed: controller.isLoading.value == SignupLoadingType.submitting
                          ? null
                          : () => controller.submit(context),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextButton(
                    onPressed: () => context.go(Routes.login),
                    child: Text('Already have an account? Sign in', style: AppTextStyle.textStyleSmallNormal),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
