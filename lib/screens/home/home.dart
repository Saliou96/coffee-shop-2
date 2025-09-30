import 'package:coffee/screens/home/widgets/coffee_grid.dart';
import 'package:coffee/screens/home/widgets/filter_coffee.dart';
import 'package:coffee/screens/home/widgets/bottom_nav.dart';
import 'package:coffee/screens/home/widgets/home_top.dart';
import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.sizeOf(context).height;
    return Scaffold(
      backgroundColor: Color.fromRGBO(255, 134, 46, 1),
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: height * 0.31,
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                decoration: BoxDecoration(
                  color: Color.fromRGBO(1, 95, 89, 1),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    children: [
                      SizedBox(height: 50),
                      FilterCoffee(),
                      // CoffeeGrid(),
                      SizedBox(height: 50),
                      Expanded(
                        child:
                            CoffeeGrid(), // La grille prend tout l'espace restant et peut scroller
                      ),
                      SizedBox(height: 50),
                      BottomNav(),
                    ],
                  ),
                ),
              ),
            ),
            HomeTop(),
          ],
        ),
      ),
    );
  }
}
