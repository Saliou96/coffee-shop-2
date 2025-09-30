import 'package:coffee/controllers/coffee_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FilterCoffee extends StatelessWidget {
  final controller = Get.put(CoffeeController());

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;
    return Obx(
      () => SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: List.generate(controller.categories.length, (index) {
            final isSelected = controller.selectedIndex.value == index;
            final category = controller.categories[index];
            final String name = category['name'] as String;
            final IconData icon = category['icon'] as IconData;
            return GestureDetector(
              onTap: () => controller.selectCategory(index),
              child: Container(
                margin: EdgeInsets.only(right: 12),
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                decoration: BoxDecoration(
                  color:
                      isSelected
                          ? Colors.white
                          : Color.fromRGBO(27, 112, 106, 1),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  children: [
                    Icon(
                      icon,
                      size: width * 0.035,
                      // color: isSelected ? Colors.black87 : Colors.white,
                    ),
                    SizedBox(width: 10),
                    Text(
                      name,
                      style: TextStyle(
                        color: isSelected ? Colors.black87 : Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
