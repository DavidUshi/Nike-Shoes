import 'package:flutter/foundation.dart';
import '../models/shoe.dart';

class ShoeProvider extends ChangeNotifier {
  final List<Shoe> _shoes = [
    Shoe(
      name: 'Air Jordan',
      price: '250',
      imagePath: 'lib/images/270.png',
      description: 'One of the greatest',
    ),
    Shoe(
      name: 'Air Work',
      price: '320',
      imagePath: 'lib/images/280.png',
      description: 'For every fliers',
    ),
    Shoe(
      name: 'Air Max Limited Edition',
      price: '400',
      imagePath: 'lib/images/260.png',
      description: 'Collectors Favourite',
    ),
  ];

  List<Shoe> get shoes => List.unmodifiable(_shoes);

  final List<Shoe> _cart = [];

  List<Shoe> getAllShoes() {
    return _shoes;
  }

  List<Shoe> getUserCart() {
    return _cart;
  }

  void addCartItems(Shoe shoe) {
    _cart.insert(0, shoe);
    notifyListeners();
  }

  void removeCartItems(Shoe shoe) {
    _cart.remove(shoe);
    notifyListeners();
  }
}
