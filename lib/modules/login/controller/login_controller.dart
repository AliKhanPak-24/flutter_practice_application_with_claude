import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import '../../../core/extensions/string_extensions.dart';
import '../../../core/utils/message.dart';
import '../../../routes/app_routes.dart';
import '../repository/login_repository.dart';
import '../repository/login_repository_impl.dart';

enum LoginLoadingType { idle, submitting }

class LoginController extends GetxController {
  // Repository is injectable so tests can swap in a fake instead of touching
  // AppPreferences/GetStorage; defaults to the real one when omitted.
  LoginController({LoginRepository? repository}) : _injectedRepository = repository;

  final LoginRepository? _injectedRepository;
  late LoginRepository loginRepository;

  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final isObscure = true.obs;
  final isLoading = LoginLoadingType.idle.obs;

  @override
  void onInit() {
    super.onInit();
    loginRepository = _injectedRepository ?? LoginRepositoryImpl();
  }

  void toggleObscure() => isObscure.value = !isObscure.value;

  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) return 'Please enter your email';
    if (!value.trim().isValidEmail) return 'Please enter a valid email';
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Please enter your password';
    if (value.length < 6) return 'Password must be at least 6 characters';
    return null;
  }

  Future<void> submit(BuildContext context) async {
    if (!formKey.currentState!.validate()) return;
    isLoading.value = LoginLoadingType.submitting;
    try {
      await loginRepository.login(email: emailController.text.trim(), password: passwordController.text);
      if (context.mounted) context.go(Routes.pokemonList);
    } catch (e) {
      Message.errorSnackBar(message: 'Login failed. $e');
    } finally {
      isLoading.value = LoginLoadingType.idle;
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
