import 'package:flutter/material.dart';
import 'package:food_delivery/pages/account_page.dart';
import 'package:food_delivery/pages/favorite.dart';
import 'package:food_delivery/pages/home.dart';

class BottomNavbarPage extends StatefulWidget {
  const BottomNavbarPage({super.key});

  @override
  State<BottomNavbarPage> createState() => _BottomNavbarPageState();
}

class _BottomNavbarPageState extends State<BottomNavbarPage> {
  int selectedIndex = 0;
  List<Widget> get pages => [
    HomeScreen(onFavouriteChanged: () => setState(() {})),
    const FavouritesPage(),
    const AccountPage(),
  ];

  void onSelectIndex(index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Dash-Dish",
          style: TextTheme.of(
            context,
          ).titleLarge!.copyWith(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: pages[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_rounded),
            label: 'Favourite',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Cart'),
        ],
        currentIndex: selectedIndex,
        onTap: onSelectIndex,
        selectedItemColor: Theme.of(context).primaryColor,
        selectedLabelStyle: TextStyle(color: Theme.of(context).primaryColor),
      ),
    );
  }
}
