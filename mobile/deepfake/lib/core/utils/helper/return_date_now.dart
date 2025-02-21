import 'package:intl/intl.dart';

String ReturnDateNow() {
  DateTime now = DateTime.now();

  // Format the date as "MMMM dd, yyyy hh:mm a"
  String formattedDate = DateFormat("MMMM dd, yyyy hh:mm a").format(now);

  print('Formatted Date: $formattedDate');

  return formattedDate;
}
