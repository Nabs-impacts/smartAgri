import '../../../core/i18n/app_localizations.dart';

const String _narrowNoBreakSpace = '\u202F';

String formatXof(num value) {
  final int rounded = value.round();
  final bool negative = rounded < 0;
  final String digits = rounded.abs().toString();
  final StringBuffer buffer = StringBuffer();
  for (int index = 0; index < digits.length; index++) {
    if (index > 0 && (digits.length - index) % 3 == 0) {
      buffer.write(_narrowNoBreakSpace);
    }
    buffer.write(digits[index]);
  }
  return '${negative ? '-' : ''}$buffer FCFA';
}

String formatKg(double value) {
  return '${_decimal(value)} kg';
}

String formatKgPerHa(double value) {
  return '${_decimal(value)} kg/ha';
}

String formatLongDate(AppLocalizations strings, DateTime value) {
  return '${value.day} ${monthName(strings, value.month)} ${value.year}';
}

String formatShortDate(DateTime value) {
  final String day = value.day.toString().padLeft(2, '0');
  final String month = value.month.toString().padLeft(2, '0');
  return '$day/$month/${value.year}';
}

String formatMonthYear(AppLocalizations strings, DateTime value) {
  return '${monthName(strings, value.month)} ${value.year}';
}

String monthName(AppLocalizations strings, int month) {
  switch (month) {
    case 1:
      return strings.month01;
    case 2:
      return strings.month02;
    case 3:
      return strings.month03;
    case 4:
      return strings.month04;
    case 5:
      return strings.month05;
    case 6:
      return strings.month06;
    case 7:
      return strings.month07;
    case 8:
      return strings.month08;
    case 9:
      return strings.month09;
    case 10:
      return strings.month10;
    case 11:
      return strings.month11;
    case 12:
      return strings.month12;
    default:
      return '';
  }
}

String formatDecimalInput(double value) {
  return _decimal(value);
}

String formatQuantity(double value, String? unit) {
  final String number = _decimal(value);
  if (unit == null || unit.trim().isEmpty) {
    return number;
  }
  return '$number ${unit.trim()}';
}

String _decimal(double value) {
  final double rounded = (value * 10).round() / 10;
  String text = rounded.toStringAsFixed(1);
  if (text.endsWith('.0')) {
    text = text.substring(0, text.length - 2);
  }
  return text.replaceAll('.', ',');
}
