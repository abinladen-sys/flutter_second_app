import 'dart:io';

void main() {
  while (true) {
    print("welcome to calculated program how many days you lived");
    print("chhose your programm");
    print("1-calculate dates\n 2- exit");
    int? input = int.parse(stdin.readLineSync()!);
    if (input == 1) {
      print("enter the date of  your birth like yyyy/mm/dd");
      String birth = stdin.readLineSync()!;
      DateTime today_date = DateTime(2026, 3, 24);
      List<String> calculate_days = birth.split("/");
      int year = 0;
      int months = 0;
      int days = 0;
      for (var i = 0; i < calculate_days.length; i++) {
        year = int.parse(calculate_days[0]);
        months = int.parse(calculate_days[1]);
        days = int.parse(calculate_days[2]);
      }
      DateTime birthdate = DateTime(year, months, days);
      DateTime today = DateTime.now();
      Duration diff = today.difference(birthdate);
      print("you lived for ${diff.inDays}days")
    } else {
      print("programm was ended");
    }
  }
}
