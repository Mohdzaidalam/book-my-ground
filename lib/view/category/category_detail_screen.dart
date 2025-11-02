import 'package:flutter/material.dart';
import 'package:flutter/material.dart';


class CategoryDetailScreen extends StatelessWidget {
  final String categoryTitle;

   CategoryDetailScreen({super.key, required this.categoryTitle});

  final List<CategoryItem> items =  [
    CategoryItem(
      imageUrl: 'https://st4.depositphotos.com/1026649/24864/i/450/depositphotos_248644192-stock-photo-panorama-of-colorful-large-playground.jpg',
      title: 'Supports on either side of the goal.',
      location: 'Agrasen institute',
      distance: '8 KM',
    ),
    CategoryItem(
      imageUrl: 'https://funorangecountyparks.com/wp-content/uploads/2024/08/universally-accessible-playground-fountain-valley-sports-theme.jpg',
      title: "Which is india's no 1 football ground",
      location: 'The Walt Disney Company',
      distance: '9 KM',
    ),
    CategoryItem(
      imageUrl: 'https://clarkcondon.com/wp-content/uploads/2016/08/Houston-Amateur-Sports-Park_header.jpg',
      title: 'Dalhousie ac, traders club and Naval Volunt.',
      location: 'General Electric',
      distance: '10 KM',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(categoryTitle),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          final item = items[index];
          return ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Container(
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      Image.network(
                        item.imageUrl,
                        height: 160,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                      Positioned(
                        top: 10,
                        right: 10,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Text(item.distance, style: const TextStyle(fontWeight: FontWeight.bold)),
                        ),
                      )
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(Icons.location_on_outlined, size: 16),
                            const SizedBox(width: 4),
                            Text(item.location, style: const TextStyle(fontSize: 13)),
                          ],
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}



class CategoryItem {
  final String imageUrl;
  final String title;
  final String location;
  final String distance;

  CategoryItem({
    required this.imageUrl,
    required this.title,
    required this.location,
    required this.distance,
  });
}
