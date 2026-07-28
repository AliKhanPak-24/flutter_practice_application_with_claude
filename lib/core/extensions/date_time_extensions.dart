import 'package:intl/intl.dart';

extension DateTimeExtensions on DateTime {
  String toYMD() => DateFormat('yyyy-MM-dd').format(this);

  String toMDY() => DateFormat('MM/dd/yyyy').format(this);

  String toMDYHms() => DateFormat('MM/dd/yyyy HH:mm:ss').format(this);

  String to12Hour() => DateFormat('h:mm a').format(this);

  bool isSameDay(DateTime other) => year == other.year && month == other.month && day == other.day;

  int get daysInMonth {
    final firstDayNextMonth = DateTime(year, month + 1, 1);
    return firstDayNextMonth.difference(DateTime(year, month, 1)).inDays;
  }
}

extension NullableDateTimeExtensions on DateTime? {
  String toMDYOrDefault({String ifNull = 'N/A'}) {
    final value = this;
    if (value == null) return ifNull;
    return DateFormat('MM/dd/yyyy').format(value);
  }
}
