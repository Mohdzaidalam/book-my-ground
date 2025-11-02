import 'package:flutter/material.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Profile',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 8),
            const ListTile(
              leading: CircleAvatar(
                radius: 28,
                backgroundColor: Colors.grey,
                child: Icon(Icons.person, size: 40, color: Colors.white),
              ),
              title: Text('John abram', style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('johnabram@gmail.com'),
            ),
            const SizedBox(height: 8),
            const Divider(thickness: 1, height: 1),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 8),
                children: const [
                  _ProfileItem(icon: Icons.person_outline, title: 'My profile'),
                  _ProfileItem(icon: Icons.settings_outlined, title: 'Settings'),
                  _ProfileItem(icon: Icons.privacy_tip_outlined, title: 'Privacy policy'),
                  _ProfileItem(icon: Icons.help_outline, title: 'Help'),
                  _ProfileItem(icon: Icons.info_outline, title: 'About us'),
                  _ProfileItem(icon: Icons.star_border, title: 'Rate us'),
                  _ProfileItem(icon: Icons.image_outlined, title: 'My grounds'),
                ],
              ),
            ),
          ],
        ),
      ),
     
    );
  }
}

class _ProfileItem extends StatelessWidget {
  final IconData icon;
  final String title;

  const _ProfileItem({required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: const Color(0xFFF9F9F9),
        child: Icon(icon, color: Colors.black),
      ),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: () {
        // Add your navigation logic here
      },
    );
  }
}

