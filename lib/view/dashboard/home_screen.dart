import 'package:flutter/material.dart';
import 'package:flutter/material.dart';

import '../../wifget/Category_Item.dart';
import '../../wifget/ground_card.dart';
import '../category/categorty.dart';
import '../category/sports_ground_detail_screen.dart';
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Hello, Jane',
                style: TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 4),
              const Text(
                'Good morning ☀️',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search',
                        prefixIcon: Icon(Icons.search),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.green.shade700,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(Icons.tune, color: Colors.white),
                  )
                ],
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Categories',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => CategoryScreen()),
                      );
                    },
                    child: const Text('View all', style: TextStyle(color: Colors.grey)),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 80,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    CategoryItem(label: 'Foot ball', icon: Icons.sports_soccer),
                    CategoryItem(label: 'Tenis', icon: Icons.sports_tennis),
                    CategoryItem(label: 'Basket ball', icon: Icons.sports_basketball),
                    CategoryItem(label: 'Volly ball', icon: Icons.sports_volleyball),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text('Popular ground', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text('View all', style: TextStyle(color: Colors.grey)),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 280,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => SportsGroundDetailScreen()),
                        );
                      },
                      child: GroundCard(
                        image:
                        'https://st4.depositphotos.com/4789283/38817/i/1600/depositphotos_388179634-stock-photo-open-city-sports-grounds-playing.jpg',
                        title: 'Hover ground',
                        location: 'Fairfield',
                        icons: [Icons.spoke, Icons.sports_tennis, Icons.sports_basketball],
                      ),
                    ),
                    GroundCard(
                      image: 'https://www.shutterstock.com/image-photo/basketball-court-260nw-361581710.jpg',
                      title: 'Sport ground',
                      location: 'Banglore',
                      icons: [],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),
              Text('Popular ground', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(
                height: 280,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => SportsGroundDetailScreen()),
                        );
                      },
                      child: GroundCard(
                        image:
                        'https://st4.depositphotos.com/4789283/38817/i/1600/depositphotos_388179634-stock-photo-open-city-sports-grounds-playing.jpg',
                        title: 'Hover ground',
                        location: 'Fairfield',
                        icons: [Icons.spoke, Icons.sports_tennis, Icons.sports_basketball],
                      ),
                    ),
                    GroundCard(
                      image: 'https://www.shutterstock.com/image-photo/basketball-court-260nw-361581710.jpg',
                      title: 'Sport ground',
                      location: 'Banglore',
                      icons: [],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
