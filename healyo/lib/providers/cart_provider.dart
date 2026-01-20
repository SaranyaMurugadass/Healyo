import 'package:flutter/foundation.dart';
import 'package:healyo/models/medicine_model.dart';
import 'package:healyo/models/medicine_model.dart';

class CartProvider with ChangeNotifier {
  final List<Medicine> _cartItems = [];

  List<Medicine> get cartItems => _cartItems;

  void addToCart(Medicine medicine) {
    _cartItems.add(medicine);
    notifyListeners();
  }

  void removeFromCart(Medicine medicine) {
    _cartItems.remove(medicine);
    notifyListeners();
  }
}