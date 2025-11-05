import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery_app_1/models/cart_item.dart';
import 'package:intl/intl.dart';

import 'food.dart';

class Restaurant extends ChangeNotifier{
  // List of food menu
  final List<Food> _menu = [
    // Burgers
    Food(
      name: 'Classic CheeseBurger',
      description:
          'A juicy beef patty with melted cheddar, lettuce, tomato, and hint of onion and pickle',
      imagePath: 'assets/images/burgers/cheese_burger0.jpeg',
      price: 0.99,
      category: FoodCategory.burgers,
      availableAddons: [
        Addon(name: 'Cheese', price: 1),
        Addon(name: 'Tomato', price: 0.5),
        Addon(name: 'Onion', price: 0.5),
        Addon(name: 'Pickle', price: 0.4),
      ],
    ),
    Food(
      name: 'Aloha Burger',
      description:
          'A tropical twist with pineapple, ham, and teriyaki sauce on a beef patty',
      imagePath: 'assets/images/burgers/aloha_burger0.jpeg',
      price: 1.50,
      category: FoodCategory.burgers,
      availableAddons: [
        Addon(name: 'Pineapple', price: 0.7),
        Addon(name: 'Ham', price: 1.2),
      ],
    ),
    Food(
      name: 'BBQ Burger',
      description:
          'A smoky BBQ flavored burger with beef patty, cheddar cheese, and crispy bacon',
      imagePath: 'assets/images/burgers/bbq_burger0.jpeg',
      price: 1.75,
      category: FoodCategory.burgers,
      availableAddons: [
        Addon(name: 'Bacon', price: 1.5),
        Addon(name: 'Cheddar Cheese', price: 1),
      ],
    ),
    Food(
      name: 'Blue Moon Burger',
      description:
          'A beef patty with blue cheese, caramelized onions, and arugula',
      imagePath: 'assets/images/burgers/bluemoon_burger0.jpeg',
      price: 2.00,
      category: FoodCategory.burgers,
      availableAddons: [
        Addon(name: 'Blue Cheese', price: 1.5),
        Addon(name: 'Caramelized Onions', price: 0.5),
      ],
    ),
    Food(
      name: 'Vegetarian Burger',
      description: 'A healthy veggie patty with lettuce, tomato, and avocado',
      imagePath: 'assets/images/burgers/vegetarien_burger.jpeg',
      price: 1.25,
      category: FoodCategory.burgers,
      availableAddons: [
        Addon(name: 'Avocado', price: 1.0),
        Addon(name: 'Lettuce', price: 0.3),
        Addon(name: 'Tomato', price: 0.5),
      ],
    ),

    // Salads
    Food(
      name: 'Asian Sesame Salad',
      description:
          'A fresh mix of greens, shredded carrots, cilantro, and crispy wonton strips with sesame dressing',
      imagePath: 'assets/images/salads/asiansesame_salad.jpeg',
      price: 3.00,
      category: FoodCategory.salads,
      availableAddons: [
        Addon(name: 'Grilled Chicken', price: 2.0),
        Addon(name: 'Avocado', price: 1.5),
      ],
    ),
    Food(
      name: 'Caesar Salad',
      description:
          'Crisp romaine lettuce with creamy Caesar dressing, croutons, and Parmesan cheese',
      imagePath: 'assets/images/salads/ceasar_salad.jpeg',
      price: 2.50,
      category: FoodCategory.salads,
      availableAddons: [
        Addon(name: 'Chicken', price: 2.0),
        Addon(name: 'Bacon', price: 1.5),
      ],
    ),
    Food(
      name: 'Greek Salad',
      description:
          'Fresh mixed greens with tomatoes, cucumbers, olives, and feta cheese',
      imagePath: 'assets/images/salads/greek_salad.jpeg',
      price: 2.75,
      category: FoodCategory.salads,
      availableAddons: [
        Addon(name: 'Extra Feta', price: 1.0),
        Addon(name: 'Olives', price: 0.5),
      ],
    ),
    Food(
      name: 'Quinoa Salad',
      description:
          'A nutritious blend of quinoa, mixed greens, cherry tomatoes, cucumber, and lemon vinaigrette',
      imagePath: 'assets/images/salads/quinoa_salad.jpeg',
      price: 3.25,
      category: FoodCategory.salads,
      availableAddons: [
        Addon(name: 'Chickpeas', price: 1.0),
        Addon(name: 'Feta Cheese', price: 1.5),
      ],
    ),
    Food(
      name: 'Southwest Salad',
      description:
          'A flavorful mix of romaine lettuce, black beans, corn, avocado, and spicy ranch dressing',
      imagePath: 'assets/images/salads/southwest_salad.jpeg',
      price: 3.00,
      category: FoodCategory.salads,
      availableAddons: [
        Addon(name: 'Grilled Chicken', price: 2.0),
        Addon(name: 'Tortilla Strips', price: 1.0),
      ],
    ),

    // Sides
    Food(
      name: 'Spiced Side',
      description: 'A delicious blend of spiced vegetables and crispy sides',
      imagePath: 'assets/images/sides/epiced_side.jpeg',
      price: 2.00,
      category: FoodCategory.sides,
      availableAddons: [
        Addon(name: 'Extra Spice', price: 0.5),
        Addon(name: 'Garlic Sauce', price: 0.5),
      ],
    ),
    Food(
      name: 'Garlic Bread',
      description: 'Warm and crispy garlic bread with a hint of parsley',
      imagePath: 'assets/images/sides/garlic_bread_side.jpeg',
      price: 1.50,
      category: FoodCategory.sides,
      availableAddons: [
        Addon(name: 'Extra Garlic', price: 0.3),
        Addon(name: 'Cheese', price: 0.5),
      ],
    ),
    Food(
      name: 'Loaded Fries',
      description: 'Crispy fries loaded with cheese, bacon, and green onions',
      imagePath: 'assets/images/sides/loadedfries_side.jpeg',
      price: 2.50,
      category: FoodCategory.sides,
      availableAddons: [
        Addon(name: 'Extra Cheese', price: 0.5),
        Addon(name: 'Jalapeños', price: 0.3),
      ],
    ),
    Food(
      name: 'Onion Rings',
      description:
          'Golden brown onion rings with a crunchy exterior and tender inside',
      imagePath: 'assets/images/sides/onion_rings_side.jpeg',
      price: 2.00,
      category: FoodCategory.sides,
      availableAddons: [
        Addon(name: 'BBQ Sauce', price: 0.5),
        Addon(name: 'Ranch Dressing', price: 0.5),
      ],
    ),
    Food(
      name: 'Sweet Potato Fries',
      description: 'Crispy sweet potato fries with a touch of sea salt',
      imagePath: 'assets/images/sides/sweet_potato_side.jpeg',
      price: 2.25,
      category: FoodCategory.sides,
      availableAddons: [
        Addon(name: 'Honey Mustard', price: 0.5),
        Addon(name: 'Cinnamon Sugar', price: 0.3),
      ],
    ),

    // Desserts
    Food(
      name: 'Chocolate Cake',
      description: 'Rich and moist chocolate cake',
      imagePath: 'assets/images/desserts/chocolate_cake.jpeg',
      price: 2.50,
      category: FoodCategory.desserts,
      availableAddons: [
        Addon(name: 'Vanilla Ice Cream', price: 1.5),
      ],
    ),
    Food(
      name: 'Fruit Salad',
      description: 'A mix of fresh seasonal fruits',
      imagePath: 'assets/images/desserts/fruit_salad.jpeg',
      price: 2.00,
      category: FoodCategory.desserts,
      availableAddons: [
        Addon(name: 'Whipped Cream', price: 0.5),
      ],
    ),

    // Drinks
    Food(
      name: 'Coca Cola',
      description: 'Refreshing cola drink',
      imagePath: 'assets/images/drinks/coca_cola.jpeg',
      price: 1.00,
      category: FoodCategory.drinks,
      availableAddons: [
        Addon(name: 'Lemon', price: 0.2),
        Addon(name: 'Ice', price: 0.1),
      ],
    ),
    Food(
      name: 'Orange Juice',
      description: 'Freshly squeezed orange juice',
      imagePath: 'assets/images/drinks/orange_juice.jpeg',
      price: 1.50,
      category: FoodCategory.drinks,
      availableAddons: [
        Addon(name: 'Ice', price: 0.1),
      ],
    ),
  ];

  // user cart
  final List<CartItem> _cart =[];

  // delivery address (which user can manually change/update)
  String _deliveryAddress = 'Sipres 5/Grand Mbao/Villa N°11';
  /*
  G E T T E R S
  */
  List<Food> get menu => _menu;
  List<CartItem> get cart => _cart;
  String get deliveryAddress => _deliveryAddress;

  /*
    O P E R A T I O N S
  */

  // add to cart
  void addToCart(Food food, List<Addon> selectedAddons){
    // see if there is a cart item already with the same food and selected addons
    CartItem? cartItem = _cart.firstWhereOrNull((item) {

      // check if the food item are the same
      bool isSameFood = item.food == food;

      // check if the list of addons item are the same
      bool isSameAddons = const ListEquality().equals(item.selectedAddons, selectedAddons);

      return isSameFood && isSameAddons;
    });

    // if item already exists, increase it's quantity
    if(cartItem != null){
      cartItem.quantity++;
    }
    // otherwise, add a new cart item to cart
    else{
      _cart.add(CartItem(food: food, selectedAddons: selectedAddons));
    }
    notifyListeners();
  }

  // remove to cart
  void removeFromCart(CartItem cartItem){
    int cartIndex = _cart.indexOf(cartItem);

    if(cartIndex != -1){
      _cart[cartIndex].quantity--;
    }else{
      _cart.removeAt(cartIndex);
    }
    notifyListeners();
  }

  // get total price of cart
  double getTotalPrice() {
    double total = 0.0;

    for(CartItem cartItem in _cart){
      double itemTotal = cartItem.food.price;

      for(Addon addon in cartItem.selectedAddons){
        itemTotal += addon.price;
      }

      total += itemTotal * cartItem.quantity;
    }

    return total;
  }

  // get total number of items in cart
  int getTotalItemCount(){
    int totalItemCount = 0;

    for(CartItem cartItem in _cart){
      totalItemCount += cartItem.quantity;
    }
    return totalItemCount;
  }

  // clear cart
  void clearCart(){
    _cart.clear();
    notifyListeners();
  }

  // update delivery address
  void updateDeliveryAddress(String newAddress){
    _deliveryAddress = newAddress;
    notifyListeners();
  }

  /*
    U T I L I T Y   F U N C T I O N S
  */

  // format list of addons into string summary
  String _formatAddons(List<Addon> addons){
    String summary = '';

    for(Addon addon in addons){
      if(summary.isNotEmpty){
        summary += '\n';
      }
      summary += '${addon.name} - ${_formatPrice(addon.price)}';
    }

    return summary;
  }

  // format list of foods into string summary

  /*
    H E L P E R S
    */

  // generate a receipt
  String displayCartReceipt(){
    final receipt = StringBuffer();
    receipt.writeln('Here you receipt.');
    receipt.writeln();

    // format the date to include up to seconds only
    String formattedDate = DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now());

    receipt.writeln(formattedDate);
    receipt.writeln();
    receipt.writeln('-----------------');

    for(final cartItem in _cart){
      receipt.writeln('${cartItem.quantity} x ${cartItem.food.name} - ${_formatPrice(cartItem.food.price)}');
      if(cartItem.selectedAddons.isNotEmpty){
        receipt.writeln('  Add-on :\n ${_formatAddons(cartItem.selectedAddons)}');
      }
      receipt.writeln();
    }
    receipt.writeln('-----------------');
    receipt.writeln();
    receipt.writeln('Total Items: ${getTotalItemCount()}');
    receipt.writeln('Total Price: ${_formatPrice(getTotalPrice())} + (\$0.99)');
    receipt.writeln();
    receipt.writeln('Delivering to: $deliveryAddress');

    return receipt.toString();
  }

  // delivery time
  String estimatedDeliveryTime() {

    final estimateTime = StringBuffer();
    // Récupérer l'heure actuelle
    DateTime now = DateTime.now();
    // Ajouter 15 minutes
    DateTime newTime = now.add(const Duration(minutes: 15));
    // Formater l'heure ajoutée avec intl
    String formattedTime = DateFormat.jm().format(newTime); // Format 'h:mm a'

    // Retourner le résultat
    estimateTime.writeln('Estimated delivery time is :$formattedTime');
    return estimateTime.toString();
  }

  // format double value into money
  String _formatPrice(double price){
    return '\$${price.toStringAsFixed(2)}';
  }
}
