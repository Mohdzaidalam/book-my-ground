import 'package:flutter/cupertino.dart';
class SplashScreenProvider with ChangeNotifier {
  String _statusText = 'Initializing...';

  String get statusText => _statusText;

  void initProvider(VoidCallback onComplete) async {
    await Future.delayed(const Duration(seconds: 2));
    _statusText = 'Loading Complete';
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 500));
    onComplete();
  }
}