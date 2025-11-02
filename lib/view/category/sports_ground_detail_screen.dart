import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../booking/booking_date_time_screen.dart';

class SportsGroundDetailScreen extends StatelessWidget {
  const SportsGroundDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 250,
                pinned: true,
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network('https://www.houstonsportspark.com/assets/1/16/SlideShowDimensionMain/Drone-Shot-_2.1.png', fit: BoxFit.cover),
                      Positioned(
                        top: 50,
                        left: 16,
                        child: CircleAvatar(
                          backgroundColor: Colors.white,
                          child: Icon(Icons.arrow_back, color: Colors.black),
                        ),
                      ),
                      Positioned(
                        top: 50,
                        right: 16,
                        child: CircleAvatar(
                          backgroundColor: Colors.white,
                          child: Icon(Icons.share, color: Colors.black),
                        ),
                      ),
                      Positioned(
                        bottom: 16,
                        left: 16,
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text("8 KM", style: TextStyle(fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.star, color: Colors.amber),
                          Text(" 4.5 (140 Reviews)", style: TextStyle(fontSize: 16)),
                          Spacer(),
                          Text("\$100.00", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                        ],
                      ),
                      SizedBox(height: 10),
                      Text("Stadium in lights and flashe..", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      SizedBox(height: 8),
                      Text(
                        "Ultricies arcu venenatis in lorem faucibus lobortis at. east odio varius nisl congue aliquam nunc est sit pull convallis magna...",
                        style: TextStyle(color: Colors.black54),
                      ),
                      TextButton(onPressed: () {}, child: Text("Read more..")),
                      SizedBox(height: 20),
                      Text("Facilities", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: ["Parking", "Camera", "Waiting", "Change"].map((e) {
                          return Column(
                            children: [
                              CircleAvatar(child: Icon(Icons.check), backgroundColor: Colors.grey.shade200),
                              SizedBox(height: 5),
                              Text(e),
                            ],
                          );
                        }).toList(),
                      ),
                      SizedBox(height: 20),
                      Text("Ground list", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      SizedBox(height: 10),
                      SizedBox(
                        height: 130,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: [
                            _buildGroundCard("Main ground", "3 Hour", "https://www.lawnpop.com/wp-content/uploads/2024/01/playground-turf-a-smart-and-safe-choice-for-your-outdoor-space.jpg"),
                            _buildGroundCard("Futsal Ground", "1 Hour", "https://www.syntheticturfnorthwest.com/wp-content/uploads/2022/09/synthetic-turf-playground.webp"),
                            _buildGroundCard("Tenis ground", "2 Hour", "https://ideal-turf.com/wp-content/uploads/2022/02/Trustworthy-Reliable-Playground-Turf-Installer.jpeg"),
                          ],
                        ),
                      ),
                      SizedBox(height: 20),
                      Text("Reviews", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      ListTile(
                        leading: CircleAvatar(backgroundImage: AssetImage("assets/user.jpg")),
                        title: Text("Floyd Miles"),
                        subtitle: Text("Qorem ipsum dolor sit amet, consectetur adipiscing elit."),
                        trailing: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [Icon(Icons.star, color: Colors.amber), Text("3.0")],
                        ),
                      ),
                      SizedBox(height: 20),
                      Text("Our popular features", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      Wrap(
                        spacing: 16,
                        runSpacing: 10,
                        children: [
                          "Hiring partners", "Grass pitch", "Natural grass pitch",
                          "Miniature field", "Outdoor / indoor"
                        ].map((e) => Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [Icon(Icons.circle, size: 8), SizedBox(width: 5), Text(e)],
                        )).toList(),
                      ),
                      SizedBox(height: 80),
                    ],
                  ),
                ),
              )
            ],
          ),
          Positioned(
            bottom: 16,
            left: 16,
            right: 16,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 16),
                backgroundColor: Colors.green,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () {
                Get.to(() => BookingDateTimeScreen());
              },
              child: Text("Book now", style: TextStyle(fontSize: 16)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGroundCard(String title, String duration, String imagePath) {
    return Container(
      width: 120,
      margin: EdgeInsets.only(right: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.green),
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.network(imagePath, height: 70, width: double.infinity, fit: BoxFit.cover),
          ),
          SizedBox(height: 5),
          Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
          Text(duration),
        ],
      ),
    );
  }
}
