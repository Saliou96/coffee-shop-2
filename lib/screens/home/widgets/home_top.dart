import 'package:flutter/material.dart';

class HomeTop extends StatelessWidget {
  const HomeTop({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;
    return Padding(
      padding: const EdgeInsets.all(15),
      child: SizedBox(
        width: width,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 30),
            // Text(
            //   'Location',
            //   style: TextStyle(color: Colors.white60, fontSize: 14),
            // ),
            // SizedBox(height: 5),
            // Row(
            //   children: [
            //     Text(
            //       'Bilzen, Tanjungbalai',
            //       style: TextStyle(
            //         color: Colors.white,
            //         fontSize: 18,
            //         fontWeight: FontWeight.bold,
            //       ),
            //     ),
            //     Icon(Icons.keyboard_arrow_down, color: Colors.white),
            //   ],
            // ),
            // SizedBox(height: 50),
            // const Search(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Icon(Icons.menu),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Icon(Icons.shopping_bag_outlined),
                  ),
                ),
              ],
            ),
            SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Coffee",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: width * 0.15,
                        fontStyle: FontStyle.italic
                      ),
                    ),
                    Text("ignites the morning",
                     style: TextStyle(
                        color: Colors.white,
                        fontSize: width * 0.075,
                        fontStyle: FontStyle.italic
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
