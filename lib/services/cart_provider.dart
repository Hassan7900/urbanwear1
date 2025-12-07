// services/cart_provider.dart
import 'package:flutter/material.dart';

class CartItem {
  final int id;
  final String name;
  final double price;
  final String image;
  int quantity;
  final String? size;
  final String? color;

  CartItem({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    this.quantity = 1,
    this.size,
    this.color,
  });

  double get totalPrice => price * quantity;

  CartItem copyWith({
    int? id,
    String? name,
    double? price,
    String? image,
    int? quantity,
    String? size,
    String? color,
  }) {
    return CartItem(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      image: image ?? this.image,
      quantity: quantity ?? this.quantity,
      size: size ?? this.size,
      color: color ?? this.color,
    );
  }
}

class CartProvider extends ChangeNotifier {
  List<CartItem> _cartItems = [];

  List<CartItem> get cartItems => _cartItems;

  int get itemCount => _cartItems.length;

  double get totalPrice {
    double total = 0;
    for (var item in _cartItems) {
      total += item.totalPrice;
    }
    return total;
  }

  bool get isCartEmpty => _cartItems.isEmpty;

  // Add item to cart
  void addToCart({
    required int id,
    required String name,
    required double price,
    required String image,
    String? size,
    String? color,
  }) {
    // Check if item already exists in cart
    final existingIndex = _cartItems.indexWhere((item) => item.id == id);

    if (existingIndex >= 0) {
      // Update quantity if item exists
      _cartItems[existingIndex] = _cartItems[existingIndex].copyWith(
        quantity: _cartItems[existingIndex].quantity + 1,
      );
    } else {
      // Add new item to cart
      _cartItems.add(CartItem(
        id: id,
        name: name,
        price: price,
        image: image,
        size: size,
        color: color,
      ));
    }

    notifyListeners();
  }

  // Remove item from cart
  void removeFromCart(int id) {
    _cartItems.removeWhere((item) => item.id == id);
    notifyListeners();
  }

  // Update quantity
  void updateQuantity(int id, int newQuantity) {
    if (newQuantity <= 0) {
      removeFromCart(id);
      return;
    }

    final index = _cartItems.indexWhere((item) => item.id == id);
    if (index >= 0) {
      _cartItems[index] = _cartItems[index].copyWith(quantity: newQuantity);
      notifyListeners();
    }
  }

  // Increase quantity by 1
  void increaseQuantity(int id) {
    final index = _cartItems.indexWhere((item) => item.id == id);
    if (index >= 0) {
      _cartItems[index] = _cartItems[index].copyWith(
        quantity: _cartItems[index].quantity + 1,
      );
      notifyListeners();
    }
  }

  // Decrease quantity by 1
  void decreaseQuantity(int id) {
    final index = _cartItems.indexWhere((item) => item.id == id);
    if (index >= 0) {
      if (_cartItems[index].quantity > 1) {
        _cartItems[index] = _cartItems[index].copyWith(
          quantity: _cartItems[index].quantity - 1,
        );
      } else {
        removeFromCart(id);
      }
      notifyListeners();
    }
  }

  // Clear cart
  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }

  // Check if item is in cart
  bool isInCart(int id) {
    return _cartItems.any((item) => item.id == id);
  }

  // Get item quantity in cart
  int getItemQuantity(int id) {
    final item = _cartItems.firstWhere((item) => item.id == id, orElse: () => CartItem(id: -1, name: '', price: 0, image: ''));
    return item.quantity;
  }
}