import 'package:flutter/material.dart';
import 'package:food_delivery/models/food_cards.dart';
import 'package:food_delivery/widgets/items_grid.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onFavouriteChanged});
  final VoidCallback onFavouriteChanged;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Card(
                  color: Colors.white,
                  elevation: 0,
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(
                        'https://img.freepik.com/premium-photo/delicious-burger-social-media-banner_1244834-2774.jpg?ga=GA1.1.1440976222.1772690578&semt=ais_rp_50_assets&w=740&q=80',
                        scale: 30,
                      ),
                    ),
                    title: Text(
                      "Karim Ashraf",
                      style: TextStyle(fontWeight: FontWeight.w900),
                    ),
                    subtitle: Text("Zanzibar, Genena"),
                    trailing: Icon(Icons.shopping_bag, color: Colors.black),
                  ),
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(24.0),
                  child: Image.network(
                    height: MediaQuery.of(context).size.height * 0.25,
                    'https://img.freepik.com/premium-photo/delicious-burger-social-media-banner_1244834-2774.jpg?ga=GA1.1.1440976222.1772690578&semt=ais_rp_50_assets&w=740&q=80',
                  ),
                ),
                SizedBox(height: MediaQuery.of(context).size.height * 0.03),
                GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 4,
                    crossAxisSpacing: 10,
                    childAspectRatio: 0.69,
                  ),
                  itemCount: food.length,
                  itemBuilder: (context, index) {
                    return ItemsGrid(
                      foodIndex: index,
                      onFavouriteChanged: onFavouriteChanged,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
        drawer: Drawer(),
      ),
    );
  }
}
