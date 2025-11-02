import 'package:book_my_ground/booking/bookinf_confirermd_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BookingPaymentScreen extends StatefulWidget {
  const BookingPaymentScreen({super.key});

  @override
  State<BookingPaymentScreen> createState() => _BookingPaymentScreenState();
}

class _BookingPaymentScreenState extends State<BookingPaymentScreen> {
  int _selectedMethod = 0;

  final List<Map<String, dynamic>> _paymentMethods = [
    {
      'label': 'Google pay',
      'icon': 'assets/icons/gpay.png', // Use appropriate asset path
    },
    {
      'label': 'Paypal',
      'icon': 'assets/icons/paypal.png',
    },
    {
      'label': 'Cash',
      'icon': 'assets/icons/cash.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Payment',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            const SizedBox(height: 16),
            ..._paymentMethods.asMap().entries.map(
                  (entry) {
                final index = entry.key;
                final method = entry.value;
                return ListTile(
                  leading: Image.asset(method['icon'], width: 32),
                  title: Text(method['label']),
                  trailing: Radio<int>(
                    value: index,
                    groupValue: _selectedMethod,
                    onChanged: (int? value) {
                      setState(() {
                        _selectedMethod = value!;
                      });
                    },
                    activeColor: const Color(0xFF006644),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.add),
              title: const Text('Add new card'),
              onTap: () {
                // Handle adding new card
              },
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Get.to(BookingConfirmedScreen());
                  // Handle payment
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF006644),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
                child: const Text('Continue', style: TextStyle(fontSize: 16)),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
