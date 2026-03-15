import 'package:collection/collection.dart';
import 'package:flutter/widgets.dart';
import 'package:foody/models/cart_item.dart';
import 'package:foody/models/food.dart';
import 'package:intl/intl.dart';

class Restaurant extends ChangeNotifier {
  //list of the food manu
  final List<Food> _menu = [
    //burgers
    Food(
      name: 'Red Chilli Burger',
      description:
          'A hot red chilli with Chicken patty, lettuce, tomato,and sliced onion and pickle',
      imagePath: 'lib/images/burgers/chilli-smoked-burger.jpg',
      price: 3.99,
      category: FoodCategory.burgers,
      availableAddons: [
        Addon(price: 1.00, name: 'Extra Onion'),
        Addon(price: 0.99, name: 'Extra chilli'),
        Addon(price: 0.99, name: 'Bacon'),
      ],
    ),
    Food(
      name: 'Crispy Chicken Burger',
      description:
          'A Chicken patty with lettuce, tomato,and sliced onion and pickle',
      imagePath: 'lib/images/burgers/crispy-chick-burger.png',
      price: 2.49,
      category: FoodCategory.burgers,
      availableAddons: [
        Addon(price: 1.00, name: 'Onion'),
        Addon(price: 0.99, name: ' Avocado'),
        Addon(price: 0.99, name: 'Bacon'),
      ],
    ),
    Food(
      name: 'Lam Burger',
      description:
          'A hot red Lam patty, lettuce, tomato,and sliced onion and pickle',
      imagePath: 'lib/images/burgers/lam-burger.jpg',
      price: 1.99,
      category: FoodCategory.burgers,
      availableAddons: [
        Addon(price: 1.00, name: 'Onion'),
        Addon(price: 0.99, name: 'chilli'),
        Addon(price: 0.99, name: 'Bacon'),
      ],
    ),
    Food(
      name: 'Smoked Hot Burger',
      description:
          'A hot smoked Chicken patty with lettuce, tomato,and sliced onion and pickle',
      imagePath: 'lib/images/burgers/smoking-hot-burger.jpg',
      price: 2.99,
      category: FoodCategory.burgers,
      availableAddons: [
        Addon(price: 1.00, name: 'Extra Onion'),
        Addon(price: 0.99, name: 'Extra chilli'),
        Addon(price: 0.99, name: 'Bacon'),
      ],
    ),
    Food(
      name: 'Hot Sausage Burger',
      description:
          'A hot sausage with lettuce, tomato,and sliced onion and pickle',
      imagePath: 'lib/images/burgers/hot-sausages-burger.jpg',
      price: 4.99,
      category: FoodCategory.burgers,
      availableAddons: [
        Addon(price: 1.00, name: 'Extra Onion'),
        Addon(price: 0.99, name: 'Extra chilli'),
        Addon(price: 0.99, name: 'Bacon'),
      ],
    ),

    //drinks
    Food(
      name: 'Mojito',
      description: 'Mix of Mango, Vodka, and lemon flavour',
      imagePath: 'lib/images/drinks/apple-juice.jpg',
      price: 4.99,
      category: FoodCategory.drinks,
      availableAddons: [
        Addon(price: 10.00, name: 'Extra Flavor'),
        Addon(price: 7.99, name: 'Vodka'),
        Addon(price: 2.99, name: 'Lemon'),
      ],
    ),
    Food(
      name: 'Mojito',
      description: 'Mix of Mango, Vodka, and lemon flavour',
      imagePath: 'lib/images/drinks/apple-juice.jpg',
      price: 4.99,
      category: FoodCategory.drinks,
      availableAddons: [
        Addon(price: 10.00, name: 'Extra Flavor'),
        Addon(price: 7.99, name: 'Vodka'),
        Addon(price: 2.99, name: 'Lemon'),
      ],
    ),
    Food(
      name: 'Mojito',
      description: 'Mix of Mango, Vodka, and lemon flavour',
      imagePath: 'lib/images/drinks/apple-juice.jpg',
      price: 4.99,
      category: FoodCategory.drinks,
      availableAddons: [
        Addon(price: 10.00, name: 'Extra Flavor'),
        Addon(price: 7.99, name: 'Vodka'),
        Addon(price: 2.99, name: 'Lemon'),
      ],
    ),
    Food(
      name: 'Mojito',
      description: 'Mix of Mango, Vodka, and lemon flavour',
      imagePath: 'lib/images/drinks/apple-juice.jpg',
      price: 4.99,
      category: FoodCategory.drinks,
      availableAddons: [
        Addon(price: 10.00, name: 'Extra Flavor'),
        Addon(price: 7.99, name: 'Vodka'),
        Addon(price: 2.99, name: 'Lemon'),
      ],
    ),
    Food(
      name: 'Mojito',
      description: 'Mix of Mango, Vodka, and lemon flavour',
      imagePath: 'lib/images/drinks/apple-juice.jpg',
      price: 4.99,
      category: FoodCategory.drinks,
      availableAddons: [
        Addon(price: 10.00, name: 'Extra Flavor'),
        Addon(price: 7.99, name: 'Vodka'),
        Addon(price: 2.99, name: 'Lemon'),
      ],
    ),

    //deserts
    Food(
      name: 'Chocolate Cherry Cake',
      description: 'Chocolate with Cherry',
      imagePath: 'lib/images/deserts/cherry-cake.jpg',
      price: 7.99,
      category: FoodCategory.desserts,
      availableAddons: [
        Addon(price: 5.00, name: 'Extra Cherry'),
        Addon(price: 4.99, name: 'Extra Chocolate'),
      ],
    ),
    Food(
      name: 'Chocolate Cherry Cake',
      description: 'Chocolate with Cherry',
      imagePath: 'lib/images/deserts/cherry-cake.jpg',
      price: 7.99,
      category: FoodCategory.desserts,
      availableAddons: [
        Addon(price: 5.00, name: 'Extra Cherry'),
        Addon(price: 4.99, name: 'Extra Chocolate'),
      ],
    ),
    Food(
      name: 'Chocolate Cherry Cake',
      description: 'Chocolate with Cherry',
      imagePath: 'lib/images/deserts/cherry-cake.jpg',
      price: 7.99,
      category: FoodCategory.desserts,
      availableAddons: [
        Addon(price: 5.00, name: 'Extra Cherry'),
        Addon(price: 4.99, name: 'Extra Chocolate'),
      ],
    ),
    Food(
      name: 'Chocolate Cherry Cake',
      description: 'Chocolate with Cherry',
      imagePath: 'lib/images/deserts/cherry-cake.jpg',
      price: 7.99,
      category: FoodCategory.desserts,
      availableAddons: [
        Addon(price: 5.00, name: 'Extra Cherry'),
        Addon(price: 4.99, name: 'Extra Chocolate'),
      ],
    ),
    Food(
      name: 'Chocolate Cherry Cake',
      description: 'Chocolate with Cherry',
      imagePath: 'lib/images/deserts/cherry-cake.jpg',
      price: 7.99,
      category: FoodCategory.desserts,
      availableAddons: [
        Addon(price: 5.00, name: 'Extra Cherry'),
        Addon(price: 4.99, name: 'Extra Chocolate'),
      ],
    ),
    Food(
      name: 'Chocolate Cherry Cake',
      description: 'Chocolate with Cherry',
      imagePath: 'lib/images/deserts/cherry-cake.jpg',
      price: 7.99,
      category: FoodCategory.desserts,
      availableAddons: [
        Addon(price: 5.00, name: 'Extra Cherry'),
        Addon(price: 4.99, name: 'Extra Chocolate'),
      ],
    ),

    //salads
    Food(
      name: 'Russian Salad',
      description:
          'A mix of creme, lettuce, tomato,and sliced onion and pickle',
      imagePath: 'lib/images/salads/russian-salad.jpg',
      price: 5.99,
      category: FoodCategory.salads,
      availableAddons: [
        Addon(price: 1.00, name: 'Extra Onion'),
        Addon(price: 0.99, name: 'Extra Tomato'),
        Addon(price: 0.99, name: 'Pickles'),
      ],
    ),
    Food(
      name: 'Russian Salad',
      description:
          'A mix of creme, lettuce, tomato,and sliced onion and pickle',
      imagePath: 'lib/images/salads/russian-salad.jpg',
      price: 5.99,
      category: FoodCategory.salads,
      availableAddons: [
        Addon(price: 1.00, name: 'Extra Onion'),
        Addon(price: 0.99, name: 'Extra Tomato'),
        Addon(price: 0.99, name: 'Pickles'),
      ],
    ),
    Food(
      name: 'Russian Salad',
      description:
          'A mix of creme, lettuce, tomato,and sliced onion and pickle',
      imagePath: 'lib/images/salads/russian-salad.jpg',
      price: 5.99,
      category: FoodCategory.salads,
      availableAddons: [
        Addon(price: 1.00, name: 'Extra Onion'),
        Addon(price: 0.99, name: 'Extra Tomato'),
        Addon(price: 0.99, name: 'Pickles'),
      ],
    ),
    Food(
      name: 'Russian Salad',
      description:
          'A mix of creme, lettuce, tomato,and sliced onion and pickle',
      imagePath: 'lib/images/salads/russian-salad.jpg',
      price: 5.99,
      category: FoodCategory.salads,
      availableAddons: [
        Addon(price: 1.00, name: 'Extra Onion'),
        Addon(price: 0.99, name: 'Extra Tomato'),
        Addon(price: 0.99, name: 'Pickles'),
      ],
    ),

    //sides
    Food(
      name: 'Spaggus Mix',
      description: 'Spaggus with lettuce, bacon',
      imagePath: 'lib/images/sides/spaggus-mix.jpg',
      price: 2.99,
      category: FoodCategory.sides,
      availableAddons: [
        Addon(price: 1.99, name: 'Extra Spaggus'),
        Addon(price: 0.99, name: 'Bacon'),
      ],
    ),
    Food(
      name: 'Spaggus Mix',
      description: 'Spaggus with lettuce, bacon',
      imagePath: 'lib/images/sides/spaggus-mix.jpg',
      price: 2.99,
      category: FoodCategory.sides,
      availableAddons: [
        Addon(price: 1.99, name: 'Extra Spaggus'),
        Addon(price: 0.99, name: 'Bacon'),
      ],
    ),
    Food(
      name: 'Spaggus Mix',
      description: 'Spaggus with lettuce, bacon',
      imagePath: 'lib/images/sides/spaggus-mix.jpg',
      price: 2.99,
      category: FoodCategory.sides,
      availableAddons: [
        Addon(price: 1.99, name: 'Extra Spaggus'),
        Addon(price: 0.99, name: 'Bacon'),
      ],
    ),
    Food(
      name: 'Spaggus Mix',
      description: 'Spaggus with lettuce, bacon',
      imagePath: 'lib/images/sides/spaggus-mix.jpg',
      price: 2.99,
      category: FoodCategory.sides,
      availableAddons: [
        Addon(price: 1.99, name: 'Extra Spaggus'),
        Addon(price: 0.99, name: 'Bacon'),
      ],
    ),
    Food(
      name: 'Spaggus Mix',
      description: 'Spaggus with lettuce, bacon',
      imagePath: 'lib/images/sides/spaggus-mix.jpg',
      price: 2.99,
      category: FoodCategory.sides,
      availableAddons: [
        Addon(price: 1.99, name: 'Extra Spaggus'),
        Addon(price: 0.99, name: 'Bacon'),
      ],
    ),
    Food(
      name: 'Spaggus Mix',
      description: 'Spaggus with lettuce, bacon',
      imagePath: 'lib/images/sides/spaggus-mix.jpg',
      price: 2.99,
      category: FoodCategory.sides,
      availableAddons: [
        Addon(price: 1.99, name: 'Extra Spaggus'),
        Addon(price: 0.99, name: 'Bacon'),
      ],
    ),
  ];

  List<Food> get menu => _menu;
  List<CartItem> get cart => _cart;

  //operations
  final List<CartItem> _cart = [];

  void addToCart(Food food, List<Addon> selectedAddons) {
    CartItem? cartItem = _cart.firstWhereOrNull((item) {
      bool isSameFood = item.food == food;

      bool isSameAddons = ListEquality().equals(
        item.selectedAddons,
        selectedAddons,
      );

      return isSameFood && isSameAddons;
    });

    if (cartItem != null) {
      cartItem.quantity++;
    } else {
      _cart.add(CartItem(food: food, selectedAddons: selectedAddons));
    }
    notifyListeners();
  }

  //remove from the cart
  void removeFromCart(CartItem cartItem) {
    int cartIndex = _cart.indexOf(cartItem);

    if (cartIndex != 1) {
      if (_cart[cartIndex].quantity > 1) {
        _cart[cartIndex].quantity--;
      } else {
        _cart.removeAt(cartIndex);
      }
    }
    notifyListeners();
  }

  //get total price of cart
  double getTotalPrice() {
    double total = 0.0;

    for (CartItem cartItem in _cart) {
      double itemTotal = cartItem.food.price;

      for (Addon addon in cartItem.selectedAddons) {
        itemTotal += addon.price;
      }
      total += itemTotal * cartItem.quantity;
    }

    return total;
  }

  // get total number of items in cart

  int getTotalItemCount() {
    int totalItemCount = 0;

    for (CartItem cartItem in _cart) {
      totalItemCount += cartItem.quantity;
    }

    return totalItemCount;
  }

  //clear cart
  void clearCart() {
    _cart.clear();
    notifyListeners();
  }

  //generate a receipt
  String displayCartReceipt() {
    final receipt = StringBuffer();
    receipt.writeln("Here's your receipt.");
    receipt.writeln();

    //format the date to include up to seconds only
    String formatteDate = DateFormat(
      'yyyy-MM-dd HH:mm:ss',
    ).format(DateTime.now());

    receipt.writeln(formatteDate);
    receipt.writeln();
    receipt.writeln('----------');

    for (final cartItem in _cart) {
      receipt.writeln(
        '${cartItem.quantity} x ${cartItem.food.name} - ${_formatPrice(cartItem.food.price)}',
      );
      if (cartItem.selectedAddons.isNotEmpty) {
        receipt.writeln(
          '   Add-ons: ${_formatAddons(cartItem.selectedAddons)}',
        );
      }
      receipt.writeln();
    }

    receipt.writeln('----------');
    receipt.writeln();
    receipt.writeln('Total Items: ${getTotalItemCount()}');
    receipt.writeln('Total Price: ${_formatPrice(getTotalPrice())}');

    return receipt.toString();
  }


  //format double value into money
  String _formatPrice(double price) {
    return '\$${price.toStringAsFixed(2)}';
  }

  //format list of address into a string summery
  String _formatAddons(List<Addon> addons) {
    return addons
        .map((addon) => '${addon.name}(${_formatPrice(addon.price)}')
        .join(', ');
  }
}
