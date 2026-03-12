class FoodCard {
  final String name;
  final String imgUrl;
  final double price;
  final bool isFavourite;

  FoodCard({
    required this.name,
    required this.imgUrl,
    required this.price,
    this.isFavourite = false,
  });

  FoodCard copyWith({
    String? name,
    String? imgUrl,
    double? price,
    bool? isFavourite,
  }) {
    return FoodCard(
      name: name ?? this.name,
      imgUrl: imgUrl ?? this.imgUrl,
      price: price ?? this.price,
      isFavourite: isFavourite ?? this.isFavourite,
    ); 
  }
}

List<FoodCard> food = [
  FoodCard(
    name: "Chicken Burger",
    imgUrl:
        "https://img.freepik.com/premium-photo/chicken-burger-studio-light-isolated-white-background_300636-4805.jpg?ga=GA1.1.1440976222.1772690578&semt=ais_rp_50_assets&w=740&q=80",
    price: 55,
  ),
  FoodCard(
    name: "Cheese Burger",
    imgUrl:
        "https://img.freepik.com/premium-psd/cheeseburger-with-extra-cheese-transparent-background_1231285-418.jpg?ga=GA1.1.1440976222.1772690578&semt=ais_rp_50_assets&w=740&q=80",
    price: 35,
  ),
  FoodCard(
    name: "Smash Burger",
    imgUrl:
        "https://img.freepik.com/premium-photo/burger-smash-beef-with-only-pickles-ketchup-realistic-professional-photo-white-background_807701-7583.jpg?ga=GA1.1.1440976222.1772690578&semt=ais_rp_50_assets&w=740&q=80",
    price: 40,
  ),
  FoodCard(
    name: "BBQ Burger",
    imgUrl:
        "https://img.freepik.com/premium-photo/tasty-spicy-bbq-beef-brisket-burnt-end-burger-isolated-white-background_787273-31817.jpg?ga=GA1.1.1440976222.1772690578&semt=ais_hybrid&w=740&q=80",
    price: 60,
  ),
  FoodCard(
    name: "lovely Burger",
    imgUrl:
        "https://img.freepik.com/free-photo/tasty-burger-isolated-white-background-fresh-hamburger-fastfood-with-beef-cheese_90220-1063.jpg?ga=GA1.1.1440976222.1772690578&semt=ais_hybrid&w=740&q=80",
    price: 30,
  ),
  FoodCard(
    name: "steak Burger",
    imgUrl:
        "https://img.freepik.com/premium-photo/fresh-tasty-burger_1109459-11601.jpg?ga=GA1.1.1440976222.1772690578&semt=ais_rp_50_assets&w=740&q=80",
    price: 45,
  ),
  FoodCard(
    name: "Chicken Wrap ",
    imgUrl:
        "https://img.freepik.com/premium-photo/chicken-wrap-with-white-background-high-quality-ult_889056-82437.jpg?ga=GA1.1.1440976222.1772690578&semt=ais_rp_50_assets&w=740&q=80",
    price: 35,
  ),
];
