import 'package:intl/intl.dart';

class UFormatter {
  UFormatter._();

  static String formatDateandTime(DateTime? date, {bool use24HourFormat = false}) {
    date ??= DateTime.now();
    final onlyDate = DateFormat('dd/MM/yyyy').format(date);
    final timeFormat = use24HourFormat ? 'HH:mm' : 'hh:mm a';
    final onlyTime = DateFormat(timeFormat).format(date);
    return '$onlyDate at $onlyTime';
  }

  static String formatCurrency(double amount) {
    return NumberFormat.currency(locale: 'en_US', symbol: '\$').format(amount);
  }

  static String formatePhoneNumber(String phnNmbr) {
    if (phnNmbr.length == 10) {
      return '(${phnNmbr.substring(0, 3)}) ${phnNmbr.substring(3, 6)} ${phnNmbr.substring(6)}';
    } else if (phnNmbr.length == 11) {
      return '(${phnNmbr.substring(0, 4)}) ${phnNmbr.substring(4, 7)} ${phnNmbr.substring(7)}';
    }
    return phnNmbr;
  }

  static String internationalFormatPhoneNumber(String phnNmbr) {
    var digitsOnly = phnNmbr.replaceAll(RegExp(r'\D'), '');

    if (digitsOnly.length < 2) return phnNmbr;

    String countryCode = '+${digitsOnly.substring(0, 2)}';
    digitsOnly = digitsOnly.substring(2);

    final formattedNumber = StringBuffer();
    formattedNumber.write('($countryCode) ');

    int i = 0;
    while (i < digitsOnly.length) {
      int grpLength = 2;
      if (i == 0 && countryCode == '+1') {
        grpLength = 3;
      }

      int end = i + grpLength;
      if (end > digitsOnly.length) {
        end = digitsOnly.length;
      }
      formattedNumber.write(digitsOnly.substring(i, end));

      if (end < digitsOnly.length) {
        formattedNumber.write(' ');
      }

      i = end;
    }

    return formattedNumber.toString();
  }

  static String formatPhoneNumberWithCountryCode(String countryCode, String phnNmbr) {
    return '$countryCode$phnNmbr';
  }
}
