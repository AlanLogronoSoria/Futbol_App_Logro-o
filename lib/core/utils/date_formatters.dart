import 'package:intl/intl.dart';

class DateFormatters {
  static String formatToYMD(DateTime date) {
    return DateFormat('yyyy-MM-dd').format(date);
  }

  static String formatToLocalTime(DateTime date) {
    // Converts to local timezone automatically if it's parsed as UTC correctly
    return DateFormat('HH:mm').format(date.toLocal());
  }
  
  static String formatToReadableDate(DateTime date) {
    return DateFormat('MMM dd, yyyy').format(date.toLocal());
  }
}
