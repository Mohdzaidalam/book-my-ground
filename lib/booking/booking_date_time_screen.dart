import 'package:book_my_ground/booking/booking_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:provider/provider.dart';
import '../provider/state_management_provider.dart'; // Make sure this path is correct

class BookingDateTimeScreen extends StatelessWidget {
  const BookingDateTimeScreen({super.key});

  final List<String> timeSlots = const [
    "10:00 PM to 12:00 PM",
    "12:00 PM to 02:00 PM",
    "02:00 PM to 04:00 PM",
    "04:00 PM to 06:00 PM",
    "06:00 PM to 08:00 PM",
    "08:00 PM to 10:00 PM",
  ];

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => BookingDateTimeModel(),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: const Text(
            'Select date & time',
            style: TextStyle(color: Colors.black, fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
        body: Consumer<BookingDateTimeModel>(
          builder: (context, model, _) {
            final displayedMonth = model.displayedMonthYear;

            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  // Month and arrows
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.chevron_left),
                        onPressed: model.previousMonth,
                      ),
                      Text(
                        "${_monthName(displayedMonth.month)} ${displayedMonth.year}",
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        icon: const Icon(Icons.chevron_right),
                        onPressed: model.nextMonth,
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  // Weekdays
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const ['Su', 'Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa']
                        .map((day) => Expanded(
                      child: Center(
                        child: Text(day, style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ))
                        .toList(),
                  ),
                  const SizedBox(height: 10),
                  // Dates grid
                  _buildCalendarGrid(model),
                  const SizedBox(height: 20),
                  // Time slot selection
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Select time',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: timeSlots.map((slot) {
                      final isSelected = model.selectedTimeSlot == slot;
                      return ChoiceChip(
                        label: Text(slot),
                        selected: isSelected,
                        onSelected: (_) => model.selectTimeSlot(slot),
                        selectedColor: Colors.green.shade100,
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.black : Colors.grey.shade800,
                        ),
                      );
                    }).toList(),
                  ),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: () {
                      Get.to(BookingDetailScreen());
                      // Navigate or process booking
                      print("Selected: ${model.selectedDate} ${model.selectedTimeSlot}");
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      minimumSize: const Size.fromHeight(50),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text("Continue", style: TextStyle(fontSize: 16)),
                  )
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildCalendarGrid(BookingDateTimeModel model) {
    final firstDayOfMonth = DateTime(model.displayedMonthYear.year, model.displayedMonthYear.month, 1);
    final daysInMonth = DateTime(model.displayedMonthYear.year, model.displayedMonthYear.month + 1, 0).day;
    final weekdayOffset = firstDayOfMonth.weekday % 7;

    final totalItems = daysInMonth + weekdayOffset;
    final rows = (totalItems / 7.0).ceil();

    return GridView.builder(
      itemCount: rows * 7,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 7),
      itemBuilder: (context, index) {
        final dayNum = index - weekdayOffset + 1;

        if (index < weekdayOffset || dayNum > daysInMonth) {
          return const SizedBox.shrink();
        }

        final isSelected = model.selectedDay == dayNum;
        return GestureDetector(
          onTap: () => model.selectDay(dayNum),
          child: Container(
            margin: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: isSelected ? Border.all(color: Colors.green) : null,
            ),
            child: Center(
              child: Text(
                '$dayNum',
                style: TextStyle(
                  color: isSelected ? Colors.green : Colors.black,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  String _monthName(int month) {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return months[month - 1];
  }
}
