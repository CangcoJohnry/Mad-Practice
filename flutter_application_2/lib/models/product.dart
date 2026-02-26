import 'package:flutter/material.dart';

class Product {
  final int id;
  late String name;
  late String description;
  late double price;
  late bool isFav;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.isFav = false,
  });
}

//PRODUCTS - changenotifier: add
class Products extends ChangeNotifier {
  final List<Product> _products = [
    Product(
      id: 1,
      name: 'iPhone 17 Pro Max',
      description: 'iPhone',
      price: 60000,
    ),
    Product(
      id: 2,
      name: 'Samsung S24 Ultra',
      description: 'Samsung',
      price: 56000,
    ),
    Product(id: 3, name: 'Oppo 123', description: 'Oppo', price: 30000),
  ];

  //getter
  List<Product> get items => _products;

  //add
  void add(Product p) {
    _products.add(p);
    notifyListeners();
  }

  void toggleFavorite(Product p) {
    p.isFav = !p.isFav;
    notifyListeners();
  }

  void toggleFavoriteById(int id) {
    //search id product
    var p = _products.firstWhere((item) => item.id == id);
    p.isFav = !p.isFav;
    notifyListeners();
  }
}