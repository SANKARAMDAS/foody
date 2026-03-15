//food item
class Food {
  final String name;
  final String description;
  final String imagePath;
  final double price;
  final FoodCategory category;
  List<Addon> availableAddons;


  Food({
    required this.description,
    required this.name,
    required this.imagePath,
    required this.price,
    required this.category,
    required this.availableAddons,
});
}

//food category
enum FoodCategory{
  burgers,
  salads,
  sides,
  desserts,
  drinks,
}

//food add-on
class Addon{
  String name;
  double price;

  Addon({
    required this.price,
    required this.name,
});
}