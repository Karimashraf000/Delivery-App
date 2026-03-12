import 'package:flutter/material.dart';
import 'package:food_delivery/models/food_cards.dart';

class FavouritesPage extends StatefulWidget {
  const FavouritesPage({super.key});

  @override
  State<FavouritesPage> createState() => _FavouritesPageState();
}

class _FavouritesPageState extends State<FavouritesPage> {
  @override
  Widget build(BuildContext context) {
    final favouriteFood = food
        .where((item) => item.isFavourite == true)
        .toList();
    if (favouriteFood.isEmpty) {
      return Scaffold(
        body: Center(
          child: Column(
            children: [
              Image.asset("assets/images/empty_state.png"),
              Text("No favourites yet "),
            ],
          ),
        ),
        drawer: Drawer(),
      );
    }
    return Scaffold(
      body: ListView.builder(
        itemCount: favouriteFood.length,
        itemBuilder: (context, index) => Card(
          child: ListTile(
            leading: Image.network(favouriteFood[index].imgUrl),
            title: Text(
              favouriteFood[index].name,
              style: const TextStyle(fontWeight: FontWeight.w900),
            ),
            subtitle: Row(
              children: [
                const Text("Price: "),
                Text(
                  "\$ ${favouriteFood[index].price}",
                  style: const TextStyle(
                    color: Color.fromARGB(255, 230, 131, 2),
                  ),
                ),
              ],
            ),
            trailing: IconButton(
              onPressed: () {
                setState(() {
                  final targetedItem = favouriteFood[index];
                  int targetedIndex = food.indexWhere(
                    (item) =>
                        item.name == targetedItem.name &&
                        item.price == targetedItem.price,
                  );
                  if (targetedIndex != -1) {
                    food[targetedIndex] = food[targetedIndex].copyWith(
                      isFavourite: false,
                    );
                  }
                });
              },
              icon: const Icon(Icons.favorite),
              color: const Color.fromARGB(255, 230, 131, 2),
            ),
          ),
        ),
      ),
      drawer: Drawer(),
    );
  }
}
