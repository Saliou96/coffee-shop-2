import 'package:coffee/controllers/coffee_controller.dart';
import 'package:coffee/models/coffee_model.dart';
import 'package:coffee/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CoffeeGrid extends StatelessWidget {
  final controller = Get.put(CoffeeController());

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;
    double height = MediaQuery.sizeOf(context).height;
    return Obx(
      () => SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: List.generate(controller.filteredCoffees.length, (index) {
            Coffee coffee = controller.filteredCoffees[index];
            return Padding(
              padding: EdgeInsets.only(right: 16),
              child: GestureDetector(
                onTap: () => Get.toNamed(AppRoutes.details, arguments: coffee),
                child: Container(
                  width: 250,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    color: Color.fromRGBO(255, 246, 239, 1),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.all(Radius.circular(20)),
                          child: Image.asset(
                            coffee.image,
                            height: height * 0.25,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        SizedBox(height: 15),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            (() {
                              final parts = coffee.name.trim().split(
                                RegExp(r'\s+'),
                              );
                              if (parts.length == 1) {
                                return Text(
                                  coffee.name,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: width * 0.05,
                                  ),
                                );
                              } else if (parts.length == 2) {
                                return RichText(
                                  text: TextSpan(
                                    style: DefaultTextStyle.of(
                                      context,
                                    ).style.copyWith(fontSize: width * 0.05),
                                    children: [
                                      TextSpan(
                                        text: parts[0] + ' ',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      TextSpan(
                                        text: parts[1],
                                        style: TextStyle(
                                          fontWeight: FontWeight.w300,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              } else {
                                return Text(
                                  coffee.name,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: width * 0.05,
                                  ),
                                );
                              }
                            }()),
                            Text(
                              '\$${coffee.price}',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: width * 0.04,
                                color: Color.fromRGBO(255, 134, 46, 1),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 15),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.star,
                                  color: Color.fromRGBO(255, 134, 46, 1),
                                  size: width * 0.04,
                                ),
                                SizedBox(width: 2),
                                Text(
                                  coffee.rating.toString(),
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: width * 0.04,
                                  ),
                                ),
                              ],
                            ),
                            Icon(
                              Icons.add,
                              color: Color.fromRGBO(255, 134, 46, 1),
                              size: width * 0.07,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
