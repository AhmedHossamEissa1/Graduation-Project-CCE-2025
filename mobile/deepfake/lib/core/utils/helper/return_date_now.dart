import 'package:intl/intl.dart';

String returnDateNow() {
  DateTime now = DateTime.now();
  String formattedDate = DateFormat("MMMM dd, yyyy hh:mm a").format(now);
  print('Formatted Date: $formattedDate'); // Debug log
  return formattedDate;
}
