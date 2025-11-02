import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../provider/state_management_provider.dart';

class _BookingDateTimeContent extends StatelessWidget {
  const _BookingDateTimeContent();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          const _MonthYearSelector(),
          const SizedBox(height: 30),
          const _CalendarGrid(),
          const SizedBox(height: 40),
          const Text(
            'Select time',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          const _TimeSlotGrid(),
          const Spacer(),
          _ContinueButton(),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _MonthYearSelector extends StatelessWidget {
  const _MonthYearSelector();

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<BookingDateTimeModel>(context);

    return Row(
      children: [
        _buildMonthYearDropdown(context, model),
        const Spacer(),
        _buildNavigationButtons(context, model),
      ],
    );
  }

  Widget _buildMonthYearDropdown(BuildContext context, BookingDateTimeModel model) {
    return Row(
      children: [
        Text(
          DateFormat('MMMM yyyy').format(model.displayedMonthYear),
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const Icon(Icons.keyboard_arrow_down),
      ],
    );
  }

  Widget _buildNavigationButtons(BuildContext context, BookingDateTimeModel model) {
    return Row(
      children: [
        IconButton(
          icon: const Icon(Icons.chevron_left, size: 30),
          onPressed: () => model.previousMonth(),
          color: Colors.black,
        ),
        IconButton(
          icon: const Icon(Icons.chevron_right, size: 30),
          onPressed: () => model.nextMonth(),
          color: Colors.black,
        ),
      ],
    );
  }
}

class _CalendarGrid extends StatelessWidget {
  const _CalendarGrid();

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<BookingDateTimeModel>(context);

    return Column(
      children: [
        _buildWeekdayHeaders(),
        const SizedBox(height: 10),
        _buildCalendarDays(context, model),
      ],
    );
  }

  Widget _buildWeekdayHeaders() {
    final weekdays = ['Su', 'Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa'];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: weekdays
          .map((day) => SizedBox(
        width: 40,
        child: Text(
          day,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
      ))
          .toList(),
    );
  }

  Widget _buildCalendarDays(BuildContext context, BookingDateTimeModel model) {
    final DateTime firstDayOfMonth = DateTime(
      model.displayedMonthYear.year,
      model.displayedMonthYear.month,
      1,
    );

    final int daysInMonth = DateTime(
      model.displayedMonthYear.year,
      model.displayedMonthYear.month + 1,
      0,
    ).day;

    final int firstWeekday = firstDayOfMonth.weekday % 7;

    List<Widget> dayWidgets = List.generate(
      firstWeekday,
          (_) => const SizedBox(width: 40, height: 40),
    );

    for (int i = 1; i <= daysInMonth; i++) {
      dayWidgets.add(_DayCell(
        day: i,
        isSelected: model.selectedDay == i &&
            model.selectedDate.month == model.displayedMonthYear.month &&
            model.selectedDate.year == model.displayedMonthYear.year,
        isToday: i == DateTime.now().day &&
            model.displayedMonthYear.month == DateTime.now().month &&
            model.displayedMonthYear.year == DateTime.now().year,
      ));
    }

    return Wrap(
      spacing: 8,
      runSpacing: 16,
      alignment: WrapAlignment.start,
      children: dayWidgets,
    );
  }
}

class _DayCell extends StatelessWidget {
  final int day;
  final bool isSelected;
  final bool isToday;

  const _DayCell({
    required this.day,
    required this.isSelected,
    required this.isToday,
  });

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<BookingDateTimeModel>(context, listen: false);

    return GestureDetector(
      onTap: () => model.selectDay(day),
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isSelected
              ? const Color(0xFF0A8A74)
              : isToday
              ? Colors.white
              : Colors.transparent,
          border: isToday && !isSelected
              ? Border.all(color: const Color(0xFF0A8A74), width: 2)
              : null,
        ),
        child: Center(
          child: Text(
            day.toString(),
            style: TextStyle(
              fontSize: 16,
              fontWeight: isSelected || isToday ? FontWeight.bold : FontWeight.normal,
              color: isSelected ? Colors.white : Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}

class _TimeSlotGrid extends StatelessWidget {
  const _TimeSlotGrid();

  @override
  Widget build(BuildContext context) {
    final timeSlots = [
      "10:00 PM to 12:00 PM",
      "12:00 PM to 02:00 PM",
      "02:00 PM to 04:00 PM",
      "04:00 PM to 06:00 PM",
      "06:00 PM to 08:00 PM",
      "08:00 PM to 10:00 PM",
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: timeSlots.length,
      itemBuilder: (context, index) {
        return _TimeSlotCell(timeSlot: timeSlots[index]);
      },
    );
  }
}

class _TimeSlotCell extends StatelessWidget {
  final String timeSlot;

  const _TimeSlotCell({required this.timeSlot});

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<BookingDateTimeModel>(context);
    final isSelected = model.selectedTimeSlot == timeSlot;

    return GestureDetector(
      onTap: () => model.selectTimeSlot(timeSlot),
      child: Container(
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFE7F7F4) : Colors.grey[100],
          borderRadius: BorderRadius.circular(30),
          border: isSelected
              ? Border.all(color: const Color(0xFF0A8A74), width: 2)
              : null,
        ),
        alignment: Alignment.center,
        child: Text(
          timeSlot,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: isSelected ? const Color(0xFF0A8A74) : Colors.black,
          ),
        ),
      ),
    );
  }
}

class _ContinueButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: () {
          // Handle booking continuation
          final model = Provider.of<BookingDateTimeModel>(context, listen: false);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Selected: ${DateFormat('MMMM d, yyyy').format(model.selectedDate)} ${model.selectedTimeSlot}',
              ),
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF0A8A74),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: const Text(
          'Continue',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}