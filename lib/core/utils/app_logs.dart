import 'package:get/get.dart';

class App {
  App._();

  static void log(String message, {bool isError = false}) {
    Get.log(message, isError: isError);
  }
}
