import 'package:flutter/cupertino.dart';

class BookingDateTimeModel with ChangeNotifier {
  DateTime _selectedDate = DateTime.now();
  int _selectedDay = DateTime.now().day;
  String _selectedTimeSlot = "12:00 PM to 02:00 PM";

  DateTime get selectedDate => _selectedDate;
  int get selectedDay => _selectedDay;
  String get selectedTimeSlot => _selectedTimeSlot;

  // Current displayed month/year
  DateTime _displayedMonthYear = DateTime.now();
  DateTime get displayedMonthYear => _displayedMonthYear;

  void selectDay(int day) {
    _selectedDay = day;
    _selectedDate = DateTime(_displayedMonthYear.year, _displayedMonthYear.month, day);
    notifyListeners();
  }

  void selectTimeSlot(String timeSlot) {
    _selectedTimeSlot = timeSlot;
    notifyListeners();
  }

  void nextMonth() {
    _displayedMonthYear = DateTime(_displayedMonthYear.year, _displayedMonthYear.month + 1, 1);
    notifyListeners();
  }

  void previousMonth() {
    _displayedMonthYear = DateTime(_displayedMonthYear.year, _displayedMonthYear.month - 1, 1);
    notifyListeners();
  }
}