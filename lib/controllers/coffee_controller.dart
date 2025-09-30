import 'package:coffee/models/coffee_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CoffeeController extends GetxController {

var categories = [
  {"name": "All Coffee", "icon": Icons.coffee},
  {"name": "Espresso", "icon": Icons.local_cafe},
  {"name": "Latte", "icon": Icons.coffee_maker},
  {"name": "Americano", "icon": Icons.coffee_outlined},
  {"name": "Mocha", "icon": Icons.local_drink},
  {"name": "Special", "icon": Icons.star},
  {"name": "Cold", "icon": Icons.ac_unit},
  {"name": "Dessert", "icon": Icons.cake},
].obs;

  var selectedIndex = 0.obs;

  List<Coffee> allCoffees = [
    Coffee(
      name: "Espresso",
      description: "Rich and bold single shot",
      price: 2,
      rating: 4.7,
      category: "Espresso",
      image: "asset/home/image1.png",
    ),
    Coffee(
      name: "Double Espresso",
      description: "Stronger double shot of espresso",
      price: 3,
      rating: 4.6,
      category: "Espresso",
      image: "asset/home/image2.png",
    ),
    Coffee(
      name: "Americano",
      description: "Espresso with hot water",
      price: 2,
      rating: 4.5,
      category: "Americano",
      image: "asset/home/image1.png",
    ),
    Coffee(
      name: "Latte",
      description: "Espresso with steamed milk",
      price: 3,
      rating: 4.8,
      category: "Latte",
      image: "asset/home/image2.png",
    ),
    Coffee(
      name: "Cappuccino",
      description: "Espresso with steamed milk foam",
      price: 3,
      rating: 4.9,
      category: "Latte",
      image: "asset/home/image1.png",
    ),
    Coffee(
      name: "Flat White",
      description: "Espresso with velvety microfoam",
      price: 3,
      rating: 4.8,
      category: "Latte",
      image: "asset/home/image2.png",
    ),
    Coffee(
      name: "Macchiato",
      description: "Espresso topped with foam",
      price: 3,
      rating: 4.4,
      category: "Espresso",
      image: "asset/home/image1.png",
    ),
    Coffee(
      name: "Mocha",
      description: "Espresso with chocolate & milk",
      price: 4,
      rating: 4.9,
      category: "Mocha",
      image: "asset/home/image1.png",
    )
  ];

  List<Coffee> get filteredCoffees {
    if (selectedIndex.value == 0) return allCoffees;
    final selectedCategory = (categories[selectedIndex.value]['name'] as String);
    return allCoffees.where((c) => c.category == selectedCategory).toList();
  }

  void selectCategory(int index) {
    selectedIndex.value = index;
  }
}
