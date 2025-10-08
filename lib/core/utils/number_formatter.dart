import 'package:intl/intl.dart';

class NumberFormatter {
  static String formatEnergy(double value, {String unit = 'kWh'}) {
    if (value < 1) {
      return '${(value * 1000).toStringAsFixed(0)} Wh';
    }
    return '${value.toStringAsFixed(2)} $unit';
  }

  static String formatPower(double value, {String unit = 'W'}) {
    if (value >= 1000) {
      return '${(value / 1000).toStringAsFixed(2)} kW';
    }
    return '${value.toStringAsFixed(0)} $unit';
  }

  static String formatCurrency(double value, {String symbol = '€'}) {
    final formatter = NumberFormat.currency(
      locale: 'fr_FR',
      symbol: symbol,
      decimalDigits: 2,
    );
    return formatter.format(value);
  }

  static String formatPercentage(double value, {int decimals = 1}) {
    return '${value.toStringAsFixed(decimals)}%';
  }

  static String formatCompact(double value) {
    if (value >= 1000000) {
      return '${(value / 1000000).toStringAsFixed(1)}M';
    } else if (value >= 1000) {
      return '${(value / 1000).toStringAsFixed(1)}k';
    }
    return value.toStringAsFixed(0);
  }
}

