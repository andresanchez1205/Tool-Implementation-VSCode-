import 'package:flutter/material.dart';
import 'package:DonutApp/util/donut_tile.dart';

class PancakeTab extends StatelessWidget {
  // list of pancakes
  final List pancakesOnSale = [
    // [ pancakeFlavor, pancakePrice, pancakeColor, imageName ]
    ["Classic", "150", Colors.orange, "lib/images/panadero.png"],
    ["Eiffel Tower", "180", Colors.red, "lib/images/panqueques (1).png"],
    ["Cutting tool", "200", Colors.green, "lib/images/panqueques (2).png"],
    ["Nutella", "220", Colors.yellow, "lib/images/panqueques.png"],
  ];

  PancakeTab({super.key});

 @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: pancakesOnSale.length,
      padding: EdgeInsets.all(12),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1 / 1.5,
      ),
      itemBuilder: (context, index) {
        return DonutTile(
          donutFlavor: pancakesOnSale[index][0],
          donutPrice: pancakesOnSale[index][1],
          donutColor: pancakesOnSale[index][2],
          imageName: pancakesOnSale[index][3],
        );
      },
    );
  }
}
