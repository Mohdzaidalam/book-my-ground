import 'package:book_my_ground/provider/splash_Screen_provider.dart';
import 'package:book_my_ground/view/dashboard/bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    final splashProvider = Provider.of<SplashScreenProvider>(context, listen: false);
    splashProvider.initProvider(() {
      Get.off(() => const MyBottomNavigationBar());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Consumer<SplashScreenProvider>(
          builder: (context, provider, child) {
            return Text('');
          },
        ),
      ),
    );
  }
}
