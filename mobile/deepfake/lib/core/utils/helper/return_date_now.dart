String ReturnDateNow() {
  DateTime now = DateTime.now();

  // Extract day, month, year, and hour
  String day = now.day.toString().padLeft(2, '0'); // Ensure two digits for day
  String month =
      now.month.toString().padLeft(2, '0'); // Ensure two digits for month
  String year = now.year.toString();
  String hour =
      now.hour.toString().padLeft(2, '0'); // Ensure two digits for hour

  // Format the date as dd/MM/yyyy
  String formattedDate = '$day/$month/$year';

  // Print the formatted date and hour
  print('Formatted Date: $formattedDate');
  print('Formatted Hour: $hour');

  return formattedDate;
}
