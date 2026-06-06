import 'package:intl/intl.dart';

class CurrencyFormatter {
  static final NumberFormat _pesoFormat = NumberFormat.currency(
    locale: 'en_PH',
    symbol: '₱',
    decimalDigits: 2,
  );

  static String formatPeso(num value) {
    return _pesoFormat.format(value);
  }
}
