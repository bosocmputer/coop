import 'package:flutter/material.dart';
import 'screens/coop_home_page.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Coop Wallet',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const CoopHomePage(),
    );
  }
}
