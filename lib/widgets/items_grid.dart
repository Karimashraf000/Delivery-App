import 'package:flutter/material.dart';
import 'package:food_delivery/models/food_cards.dart';

class ItemsGrid extends StatefulWidget {
  final int foodIndex;
  final VoidCallback onFavouriteChanged;

  const ItemsGrid({
    super.key,
    required this.foodIndex,
    required this.onFavouriteChanged,
  });

  @override
  State<ItemsGrid> createState() => _ItemsGridState();
}

class _ItemsGridState extends State<ItemsGrid> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Card(
        color: Colors.white,
        child: Stack(
          children: [
            Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.network(
                    food[widget.foodIndex].imgUrl,
                    fit: BoxFit.cover,
                    height: MediaQuery.of(context).size.height * 0.2,
                  ),
                ),
                Text(
                  food[widget.foodIndex].name,
                  style: TextTheme.of(context).titleMedium!.copyWith(
                    fontWeight: FontWeight.w700,
                    fontFamily: 'OpenSans',
                  ),
                ),
                SizedBox(height: MediaQuery.of(context).size.height * 0.01),
                Text(
                  '\$ ${food[widget.foodIndex].price} ',
                  style: TextTheme.of(context).titleLarge!.copyWith(
                    fontWeight: FontWeight.w700,
                    fontFamily: 'OpenSans',
                    color: Theme.of(context).primaryColor,
                  ),
                  textAlign: TextAlign.end,
                ),
              ],
            ),
            IconButton(
              onPressed: () {
                setState(() {
                  food[widget.foodIndex] = food[widget.foodIndex].copyWith(
                    isFavourite: !food[widget.foodIndex].isFavourite,
                  );
                  widget.onFavouriteChanged();
                });
              },
              icon: Icon(
                food[widget.foodIndex].isFavourite
                    ? Icons.favorite
                    : Icons.favorite_border,
                color: Theme.of(context).primaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
