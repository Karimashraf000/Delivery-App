import 'package:flutter/material.dart';
import 'package:food_delivery/pages/bottom_nav.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: const Color.fromARGB(255, 237, 81, 34),
        primaryColorDark: Color.fromARGB(255, 255, 233, 226),
        scaffoldBackgroundColor: Color.fromARGB(255, 255, 242, 233),
        textTheme: TextTheme(),
      ),
      home: BottomNavbarPage(),
    );
  }
}
