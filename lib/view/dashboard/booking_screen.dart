import 'package:flutter/material.dart';


class BookingScreen extends StatelessWidget {
  const BookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('My booking', style: TextStyle(fontWeight: FontWeight.bold)),
          bottom: const TabBar(
            indicatorColor: Colors.green,
            labelColor: Colors.green,
            unselectedLabelColor: Colors.grey,
            labelStyle: TextStyle(fontWeight: FontWeight.bold),
            tabs: [
              Tab(text: "Upcoming"),
              Tab(text: "Completed"), // "Completed" is misspelled in the image, feel free to fix it
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            BookingList(),
            Center(child: Text("No completed bookings.")),
          ],
        ),
      ),
    );
  }
}

class BookingList extends StatelessWidget {
  const BookingList({super.key});

  @override
  Widget build(BuildContext context) {
    final bookings = [
      {
        "title": "Since ground hocky",
        "location": "Greece",
        "date": "Greece",
        "image": "https://www.espplay.co.uk/wp-content/uploads/2017/04/SPORT-Muga-Pitch-1.jpg",
      },
      {
        "title": "Boys and girls running at park",
        "location": "Agrasen",
        "date": "Agrasen",
        "image": "https://img.freepik.com/free-photo/basketball-court_1127-3006.jpg?semt=ais_hybrid&w=740",
      },
      {
        "title": "Shot smiley girl jumping rope",
        "location": "Shot smile",
        "date": "Shot smile",
        "image": "https://c8.alamy.com/comp/2GY9AKB/sports-playground-for-basketball-and-football-in-open-air-2GY9AKB.jpg",
      },
      {
        "title": "Symbols ground",
        "location": "Bangalore",
        "date": "Bangalore",
        "image": "https://playgroundprofessionals.com/sites/playgroundprofessionals.com/files/2022-02/playground-sports.jpg",
      },
      {
        "title": "Since ground hocky",
        "location": "Greece",
        "date": "Greece",
        "image": "https://st4.depositphotos.com/1026649/24864/i/450/depositphotos_248644192-stock-photo-panorama-of-colorful-large-playground.jpg",
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: bookings.length,
      itemBuilder: (context, index) {
        final booking = bookings[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  booking["image"]!,
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      booking["title"]!,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.location_on_outlined, size: 16, color: Colors.grey),
                        const SizedBox(width: 4),
                        Text(booking["location"]!, style: const TextStyle(color: Colors.grey)),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.calendar_today_outlined, size: 16, color: Colors.grey),
                        const SizedBox(width: 4),
                        Text(booking["date"]!, style: const TextStyle(color: Colors.grey)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
