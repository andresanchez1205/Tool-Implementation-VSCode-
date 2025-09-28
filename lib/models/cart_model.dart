// cart_model.dart - Modelos de datos y lógica del carrito
import 'package:flutter/material.dart';

// Modelo de una dona individual
class Donut {
  final String flavor;
  final double price;
  final String image;
  final Color color;

  Donut({
    required this.flavor,
    required this.price,
    required this.image,
    required this.color,
  });
}

// Modelo de un item en el carrito (dona + cantidad)
class CartItem {
  final Donut donut;
  int quantity;
  CartItem({required this.donut, this.quantity = 1});
}

// Modelo del carrito de compras
class CartModel extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  // Calcula el total del carrito
  double get totalPrice =>
      _items.fold(0, (total, current) => total + current.donut.price * current.quantity);

  // Agrega una dona (aumenta cantidad si ya existe)
  void addItem(Donut donut) {
    final index = _items.indexWhere((item) =>
      item.donut.flavor == donut.flavor &&
      item.donut.price == donut.price &&
      item.donut.image == donut.image &&
      item.donut.color == donut.color
    );
    if (index != -1) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(donut: donut));
    }
    notifyListeners();
  }

  // Quita una unidad de una dona
  void removeItem(Donut donut) {
    final index = _items.indexWhere((item) => item.donut.flavor == donut.flavor);
    if (index != -1) {
      if (_items[index].quantity > 1) {
        _items[index].quantity--;
      } else {
        _items.removeAt(index);
      }
      notifyListeners();
    }
  }

  // Elimina todas las unidades de una dona
  void removeAllOfItem(Donut donut) {
    _items.removeWhere((item) => item.donut.flavor == donut.flavor);
    notifyListeners();
  }

  // Vacía el carrito
  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
