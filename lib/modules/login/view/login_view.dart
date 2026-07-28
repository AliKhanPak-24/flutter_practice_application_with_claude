import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import '../../../core/global_widgets/custom_button.dart';
import '../../../core/global_widgets/custom_text_field.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_text_style.dart';
import '../../../routes/app_routes.dart';
import '../controller/login_controller.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller =
        Get.isRegistered<LoginController>() ? Get.find<LoginController>() : Get.put(LoginController());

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
                  Text('Pokémon App', style: AppTextStyle.textStyleLargeBold, textAlign: TextAlign.center),
                  const SizedBox(height: 8),
                  Text('Sign in to continue', style: AppTextStyle.textStyleSmallNormal, textAlign: TextAlign.center),
                  const SizedBox(height: 32),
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
                      hintText: 'Enter your password',
                      controller: controller.passwordController,
                      obscureText: controller.isObscure.value,
                      validator: controller.validatePassword,
                      textInputAction: TextInputAction.done,
                      suffixIcon: IconButton(
                        icon: Icon(controller.isObscure.value ? Icons.visibility_off : Icons.visibility),
                        onPressed: controller.toggleObscure,
                      ),
                      onSubmitted: (_) => controller.submit(context),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Obx(
                    () => CustomButton(
                      title: controller.isLoading.value == LoginLoadingType.submitting ? 'Signing in...' : 'Sign In',
                      onPressed:
                          controller.isLoading.value == LoginLoadingType.submitting ? null : () => controller.submit(context),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextButton(
                    onPressed: () => context.go(Routes.signup),
                    child: Text("Don't have an account? Create one", style: AppTextStyle.textStyleSmallNormal),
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
