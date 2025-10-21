
import 'package:flutter/material.dart';
import 'modules/dashboard/views/dashboard_view.dart';
import 'core/theme/style.dart';

void main() {
  runApp(const SupermarketApp());
}

class SupermarketApp extends StatelessWidget {
  const SupermarketApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Supermarket Order App',
      theme: ThemeData(
        primaryColor: primaryColor,
        scaffoldBackgroundColor: secondaryColor,
        textTheme: appTextTheme,
        useMaterial3: true,
      ),
      home: const DashboardView(),
    );
  }
}

