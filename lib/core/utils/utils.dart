import 'package:flutter/services.dart';

// Blocks any input containing the digit "0" (e.g. for fields that must never be zero).
class NoZeroAllowedFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.text.contains('0')) {
      return oldValue;
    }
    return newValue;
  }
}
