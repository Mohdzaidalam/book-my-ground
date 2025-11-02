import 'package:flutter/material.dart';
import 'package:flutter/material.dart';

import 'category_detail_screen.dart';

class CategoryScreen extends StatelessWidget {
   CategoryScreen({super.key});

  final List<Map<String, dynamic>> categories = const [
    {"label": "Foot ball", "icon": Icons.sports_soccer, "color": Color(0xFFFDF1DC)},
    {"label": "Tenis", "icon": Icons.sports_tennis, "color": Color(0xFFD9F5C6)},
    {"label": "Basket ball", "icon": Icons.sports_basketball, "color": Color(0xFFFEECD8)},
    {"label": "Volly ball", "icon": Icons.sports_volleyball, "color": Color(0xFFE6F3FE)},
    {"label": "Cricket", "icon": Icons.sports_cricket, "color": Color(0xFFFEEAEA)},
    {"label": "kabaddi", "icon": Icons.sports_martial_arts, "color": Color(0xFFF0E3D4)},
    {"label": "Badminton", "icon": Icons.sports, "color": Color(0xFFDAF4FE)},
    {"label": "Golf", "icon": Icons.sports_golf, "color": Color(0xFFE7F3F9)},
    {"label": "Archery", "icon": Icons.architecture, "color": Color(0xFFE2DFF7)},
    {"label": "Baseball", "icon": Icons.sports_baseball, "color": Color(0xFFFCEBE5)},
    {"label": "Biathlon", "icon": Icons.downhill_skiing, "color": Color(0xFFE3F2FD)},
    {"label": "Shooting", "icon": Icons.adjust, "color": Color(0xFFFDE9E9)},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Categories"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: categories.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            crossAxisSpacing: 12,
            mainAxisSpacing: 20,
            childAspectRatio: 0.8,
          ),
          itemBuilder: (context, index) {
            final category = categories[index];
            return Column(
              children: [
                InkWell(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>CategoryDetailScreen(categoryTitle: category['label'])));
                  },
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: category['color'],
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      category['icon'],
                      size: 28,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  category['label'],
                  style: const TextStyle(fontSize: 13),
                  textAlign: TextAlign.center,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
