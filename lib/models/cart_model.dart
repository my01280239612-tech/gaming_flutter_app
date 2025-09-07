import 'package:flutter/material.dart';
import 'package:gaming_flutter/gaming/helpers/gModel.dart';

class CartModel extends ChangeNotifier {
  final List<GamingModel> _items = [];

  List<GamingModel> get items => _items;

  void addItem(GamingModel game) {
    _items.add(game);
    notifyListeners();
  }

  void removeItem(GamingModel game) {
    _items.remove(game);
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}