import 'package:intl/intl.dart';

class CurrencyFormatter {
  // USD formatting for all pages
  static final NumberFormat _usd = NumberFormat.currency(locale: 'en_US', symbol: '\$');

  // Kept the method name for backward compatibility across the app
  static String formatInr(num amount) {
    return _usd.format(amount);
  }
}
