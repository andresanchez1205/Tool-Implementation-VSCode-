import 'package:flutter/material.dart';
import 'package:DonutApp/util/donut_tile.dart';

class DonutTab extends StatelessWidget {
  final List donutsOnSale = [
    ["Choco Classic", "20", Colors.blue, "lib/images/donas.png"],
    ["The Rainbow", "30", Colors.red, "lib/images/rosquilla (1).png"],
    ["Red Velvet", "150", Colors.purple, "lib/images/rosquilla (2).png"],
    ["Taro Donut", "100", Colors.brown, "lib/images/rosquilla (3).png"],
  ];

  DonutTab({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: donutsOnSale.length,
      padding: EdgeInsets.all(12),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1 / 1.5,
      ),
      itemBuilder: (context, index) {
        return DonutTile(
          donutFlavor: donutsOnSale[index][0],
          donutPrice: donutsOnSale[index][1],
          donutColor: donutsOnSale[index][2],
          imageName: donutsOnSale[index][3],
        );
      },
    );
  }
}