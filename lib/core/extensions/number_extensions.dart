import 'package:intl/intl.dart';

extension NumExtensions on num {
  String toCurrency() => NumberFormat('#,##0.00', 'en_US').format(this);

  String toCurrencyWithoutDecimal() => NumberFormat('#,##0', 'en_US').format(this);
}

extension DoubleExtensions on double {
  bool get isWholeNumber => this % 1 == 0;

  String toIntIfWhole() => isWholeNumber ? toInt().toString() : toString();
}
