import 'package:intl/intl.dart';

class CurrencyFormatter {
  static String rupiah(int number) {
    return NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    ).format(number);
  }
}