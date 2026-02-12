import 'package:flutter/foundation.dart';
import '../models/restaurant.dart';

class RestaurantProvider extends ChangeNotifier {
  List<Restaurant> _restaurants = [];
  List<FoodItem> _foodItems = [];
  String _selectedCategory = 'All';
  String _searchQuery = '';

  RestaurantProvider() {
    _loadData();
  }

  List<Restaurant> get restaurants => _restaurants;
  List<FoodItem> get foodItems => _foodItems;
  String get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;

  set selectedCategory(String value) {
    _selectedCategory = value;
    notifyListeners();
  }

  set searchQuery(String value) {
    _searchQuery = value;
    notifyListeners();
  }

  List<Restaurant> get filteredRestaurants {
    var list = _restaurants.where((r) {
      final matchesCategory = _selectedCategory == 'All' ||
          r.category.toLowerCase().contains(_selectedCategory.toLowerCase());
      final matchesSearch = _searchQuery.isEmpty ||
          r.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          r.tags.any((t) => t.toLowerCase().contains(_searchQuery.toLowerCase()));
      return matchesCategory && matchesSearch;
    }).toList();
    return list;
  }

  List<FoodItem> getFoodItemsByRestaurant(String restaurantId) {
    return _foodItems.where((f) => f.restaurantId == restaurantId).toList();
  }

  Restaurant? getRestaurantById(String id) {
    try {
      return _restaurants.firstWhere((r) => r.id == id);
    } catch (_) {
      return null;
    }
  }

  FoodItem? getFoodItemById(String id) {
    try {
      return _foodItems.firstWhere((f) => f.id == id);
    } catch (_) {
      return null;
    }
  }

  void _loadData() {
    _restaurants = _getMockRestaurants();
    _foodItems = _getMockFoodItems();
  }

  List<Restaurant> _getMockRestaurants() {
    const baseImg = 'https://images.unsplash.com/photo-';
    return [
      Restaurant(
        id: '1',
        name: 'McDonald\'s',
        imageUrl: '${baseImg}1568901346375-23c9450c58cd?w=400',
        category: 'Fast Food',
        rating: 4.3,
        reviewCount: 12450,
        deliveryTime: '25-35 min',
        deliveryFee: 'Rs. 49',
        isPromoted: true,
        tags: ['Burgers', 'Fries', 'Quick Bites'],
      ),
      Restaurant(
        id: '2',
        name: 'Pizza Hut',
        imageUrl: '${baseImg}1513104890138-7c749659a591?w=400',
        category: 'Pizza',
        rating: 4.5,
        reviewCount: 8920,
        deliveryTime: '35-45 min',
        deliveryFee: 'Rs. 69',
        isPromoted: true,
        tags: ['Pizza', 'Pasta', 'Wings'],
      ),
      Restaurant(
        id: '3',
        name: 'KFC',
        imageUrl: '${baseImg}1528605248644-14dd04022da1?w=400',
        category: 'Fast Food',
        rating: 4.2,
        reviewCount: 15600,
        deliveryTime: '30-40 min',
        deliveryFee: 'Rs. 49',
        tags: ['Fried Chicken', 'Burgers'],
      ),
      Restaurant(
        id: '4',
        name: 'Burger King',
        imageUrl: '${baseImg}1568901346375-23c9450c58cd?w=400',
        category: 'Fast Food',
        rating: 4.1,
        reviewCount: 6780,
        deliveryTime: '25-35 min',
        deliveryFee: 'Rs. 59',
        tags: ['Burgers', 'Whopper'],
      ),
      Restaurant(
        id: '5',
        name: 'Karachi Biryani',
        imageUrl: '${baseImg}1563379091339-03b21ab4a4f8?w=400',
        category: 'Biryani',
        rating: 4.6,
        reviewCount: 2340,
        deliveryTime: '40-50 min',
        deliveryFee: 'Rs. 79',
        isPromoted: true,
        tags: ['Biryani', 'Karahi', 'Desi'],
      ),
      Restaurant(
        id: '6',
        name: 'Subway',
        imageUrl: '${baseImg}1553979459-d2229ba7433b?w=400',
        category: 'Sandwiches',
        rating: 4.0,
        reviewCount: 4320,
        deliveryTime: '20-30 min',
        deliveryFee: 'Rs. 49',
        tags: ['Sandwiches', 'Healthy'],
      ),
      Restaurant(
        id: '7',
        name: 'Gloria Jean\'s',
        imageUrl: '${baseImg}1495474472287-4d71bcdd2085?w=400',
        category: 'Coffee',
        rating: 4.4,
        reviewCount: 2100,
        deliveryTime: '25-35 min',
        deliveryFee: 'Rs. 59',
        tags: ['Coffee', 'Desserts', 'Bakery'],
      ),
      Restaurant(
        id: '8',
        name: 'Dawat Restaurant',
        imageUrl: '${baseImg}1544025162-d76694265947?w=400',
        category: 'Desi',
        rating: 4.7,
        reviewCount: 3450,
        deliveryTime: '45-55 min',
        deliveryFee: 'Rs. 99',
        isPromoted: true,
        tags: ['Karahi', 'Biryani', 'BBQ', 'Naan'],
      ),
    ];
  }

  List<FoodItem> _getMockFoodItems() {
    const baseImg = 'https://images.unsplash.com/photo-';
    return [
      FoodItem(
        id: 'f1',
        name: 'Big Mac',
        description: 'Two all beef patties, special sauce, lettuce',
        imageUrl: '${baseImg}1568901346375-23c9450c58cd?w=400',
        price: 650,
        originalPrice: '750',
        restaurantId: '1',
        isBestSeller: true,
      ),
      FoodItem(
        id: 'f2',
        name: 'McChicken',
        description: 'Crispy chicken burger with mayo',
        imageUrl: '${baseImg}1568901346375-23c9450c58cd?w=400',
        price: 450,
        restaurantId: '1',
      ),
      FoodItem(
        id: 'f3',
        name: 'Medium Fries',
        description: 'Crispy golden french fries',
        imageUrl: '${baseImg}1573080496219-bb080dd4f877?w=400',
        price: 200,
        restaurantId: '1',
        isBestSeller: true,
      ),
      FoodItem(
        id: 'f4',
        name: 'Margherita Pizza',
        description: 'Classic tomato and mozzarella',
        imageUrl: '${baseImg}1513104890138-7c749659a591?w=400',
        price: 950,
        originalPrice: '1100',
        restaurantId: '2',
        isBestSeller: true,
      ),
      FoodItem(
        id: 'f5',
        name: 'BBQ Chicken Pizza',
        description: 'BBQ sauce, chicken, onions',
        imageUrl: '${baseImg}1513104890138-7c749659a591?w=400',
        price: 1150,
        restaurantId: '2',
      ),
      FoodItem(
        id: 'f6',
        name: '2 Piece Chicken',
        description: 'Crispy fried chicken with fries',
        imageUrl: '${baseImg}1528605248644-14dd04022da1?w=400',
        price: 550,
        restaurantId: '3',
        isBestSeller: true,
      ),
      FoodItem(
        id: 'f7',
        name: 'Zinger Burger',
        description: 'Spicy chicken burger',
        imageUrl: '${baseImg}1568901346375-23c9450c58cd?w=400',
        price: 500,
        restaurantId: '3',
      ),
      FoodItem(
        id: 'f8',
        name: 'Whopper',
        description: 'Flame grilled beef burger',
        imageUrl: '${baseImg}1568901346375-23c9450c58cd?w=400',
        price: 750,
        originalPrice: '850',
        restaurantId: '4',
        isBestSeller: true,
      ),
      FoodItem(
        id: 'f9',
        name: 'Chicken Biryani (Full)',
        description: 'Authentic Karachi style biryani',
        imageUrl: '${baseImg}1563379091339-03b21ab4a4f8?w=400',
        price: 450,
        restaurantId: '5',
        isBestSeller: true,
      ),
      FoodItem(
        id: 'f10',
        name: 'Chicken Karahi (Half)',
        description: 'Spicy desi chicken karahi',
        imageUrl: '${baseImg}1544025162-d76694265947?w=400',
        price: 850,
        restaurantId: '5',
      ),
    ];
  }
}
