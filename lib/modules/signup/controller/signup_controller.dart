import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import '../../../core/extensions/string_extensions.dart';
import '../../../core/utils/message.dart';
import '../../../routes/app_routes.dart';
import '../repository/signup_repository.dart';
import '../repository/signup_repository_impl.dart';

enum SignupLoadingType { idle, submitting }

class SignupController extends GetxController {
  // Repository is injectable so tests can swap in a fake instead of touching
  // AppPreferences/GetStorage; defaults to the real one when omitted.
  SignupController({SignupRepository? repository}) : _injectedRepository = repository;

  final SignupRepository? _injectedRepository;
  late SignupRepository signupRepository;

  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final isObscure = true.obs;
  final isConfirmObscure = true.obs;
  final isLoading = SignupLoadingType.idle.obs;

  @override
  void onInit() {
    super.onInit();
    signupRepository = _injectedRepository ?? SignupRepositoryImpl();
  }

  void toggleObscure() => isObscure.value = !isObscure.value;

  void toggleConfirmObscure() => isConfirmObscure.value = !isConfirmObscure.value;

  String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) return 'Please enter your name';
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) return 'Please enter your email';
    if (!value.trim().isValidEmail) return 'Please enter a valid email';
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Please enter a password';
    if (value.length < 6) return 'Password must be at least 6 characters';
    return null;
  }

  String? validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) return 'Please confirm your password';
    if (value != passwordController.text) return 'Passwords do not match';
    return null;
  }

  Future<void> submit(BuildContext context) async {
    if (!formKey.currentState!.validate()) return;
    isLoading.value = SignupLoadingType.submitting;
    try {
      await signupRepository.signup(
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text,
      );
      if (context.mounted) context.go(Routes.pokemonList);
    } catch (e) {
      Message.errorSnackBar(message: 'Sign up failed. $e');
    } finally {
      isLoading.value = SignupLoadingType.idle;
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
