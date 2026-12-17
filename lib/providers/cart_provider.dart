
import 'package:flutter/material.dart';
import '../models/product_model.dart';

class CartProvider extends ChangeNotifier {
  final List<Product> _products = [
    Product(
      id: 1,
      name: 'Laptop',
      price: 100000,
      description: 'Powerful laptop for work and study.',
      imageUrl: 'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=500',
    ),
    Product(
      id: 2,
      name: 'Headphones',
      price: 5000,
      description: 'Premium wireless headphones.',
      imageUrl: 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=500',
    ),
    Product(
      id: 3,
      name: 'Smart Watch',
      price: 8000,
      description: 'Smart watch with modern features.',
      imageUrl: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=500',
    ),
    Product(
      id: 4,
      name: 'Keyboard',
      price: 3000,
      description: 'Comfortable computer keyboard.',
      imageUrl: 'https://images.unsplash.com/photo-1587829741301-dc798b83add3?w=500',
    ),
    Product(
      id: 5,
      name: 'Mouse',
      price: 1500,
      description: 'Wireless computer mouse.',
      imageUrl: 'https://images.unsplash.com/photo-1527814050087-3793815479db?w=500',
    ),
  ];

  final Map<int, Product> _cart = {};
  final Set<int> _favorites = {};

  List<Product> get products => List.unmodifiable(_products);

  List<Product> get cartItems => _cart.values.toList();

  List<Product> get favoriteItems =>
      _products.where((product) => _favorites.contains(product.id)).toList();

  int get totalItems =>
      _cart.values.fold(0, (sum, item) => sum + item.quantity);

  double get totalPrice => _cart.values.fold(
    0,
        (sum, item) => sum + (item.price * item.quantity),
  );

  bool isFavorite(int id) => _favorites.contains(id);

  int getQuantity(int id) => _cart[id]?.quantity ?? 0;

  void addToCart(Product product) {
    if (_cart.containsKey(product.id)) {
      final oldProduct = _cart[product.id]!;
      _cart[product.id] = oldProduct.copyWith(
        quantity: oldProduct.quantity + 1,
      );
    } else {
      _cart[product.id] = product.copyWith(quantity: 1);
    }

    notifyListeners();
  }

  void removeFromCart(int id) {
    _cart.remove(id);
    notifyListeners();
  }

  void updateQuantity(int id, int quantity) {
    if (!_cart.containsKey(id)) return;

    if (quantity <= 0) {
      removeFromCart(id);
      return;
    }

    _cart[id] = _cart[id]!.copyWith(quantity: quantity);
    notifyListeners();
  }

  void increaseQuantity(int id) {
    if (!_cart.containsKey(id)) return;
    updateQuantity(id, _cart[id]!.quantity + 1);
  }

  void decreaseQuantity(int id) {
    if (!_cart.containsKey(id)) return;
    updateQuantity(id, _cart[id]!.quantity - 1);
  }

  void toggleFavorite(int id) {
    if (_favorites.contains(id)) {
      _favorites.remove(id);
    } else {
      _favorites.add(id);
    }

    notifyListeners();
  }

  bool isInCart(int id) => _cart.containsKey(id);
}
