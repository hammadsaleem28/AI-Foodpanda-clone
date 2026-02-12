import 'package:flutter/foundation.dart';
import '../models/restaurant.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];
  String? _deliveryAddress = 'Home - House 123, Street 5, Block A';
  bool _isDelivery = true;

  List<CartItem> get items => List.unmodifiable(_items);
  String? get deliveryAddress => _deliveryAddress;
  bool get isDelivery => _isDelivery;
  bool get isEmpty => _items.isEmpty;

  double get subtotal => _items.fold(0, (sum, item) => sum + item.totalPrice);
  double get deliveryFee => 79.0;
  double get total => subtotal + deliveryFee;

  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  void addItem(FoodItem foodItem, {int quantity = 1}) {
    final existing = _items.indexWhere((i) => i.foodItem.id == foodItem.id);
    if (existing >= 0) {
      _items[existing].quantity += quantity;
    } else {
      _items.add(CartItem(foodItem: foodItem, quantity: quantity));
    }
    notifyListeners();
  }

  void updateQuantity(String foodId, int quantity) {
    if (quantity <= 0) {
      removeItem(foodId);
      return;
    }
    final index = _items.indexWhere((i) => i.foodItem.id == foodId);
    if (index >= 0) {
      _items[index].quantity = quantity;
      notifyListeners();
    }
  }

  void removeItem(String foodId) {
    _items.removeWhere((i) => i.foodItem.id == foodId);
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  void setDeliveryMode(bool isDelivery) {
    _isDelivery = isDelivery;
    notifyListeners();
  }

  void setDeliveryAddress(String? address) {
    _deliveryAddress = address;
    notifyListeners();
  }

  int getQuantity(String foodId) {
    try {
      return _items.firstWhere((i) => i.foodItem.id == foodId).quantity;
    } catch (_) {
      return 0;
    }
  }

  bool isInCart(String foodId) => getQuantity(foodId) > 0;
}
