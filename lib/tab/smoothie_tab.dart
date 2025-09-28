import 'package:flutter/material.dart';
import 'package:DonutApp/util/donut_tile.dart';

class SmoothieTab extends StatefulWidget {

  const SmoothieTab({super.key});

  @override
  State<SmoothieTab> createState() => _SmoothieTabState();
}

class _SmoothieTabState extends State<SmoothieTab> {
  // list of smoothies
  final List smoothiesOnSale = [
    // [ smoothieFlavor, smoothiePrice, smoothieColor, imageName ]
    ["Yellow Blast", "85", Colors.orange, "lib/images/mango.png"],
    ["Rodahot", "90", Colors.red, "lib/images/zalamero.png"],
    ["Bloody Shot", "85", Colors.green, "lib/images/cereza.png"],
    ["Greenahawk", "110", Colors.yellow, "lib/images/apio.png"],
  ];

 @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: smoothiesOnSale.length,
      padding: EdgeInsets.all(12),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1 / 1.5,
      ),
      itemBuilder: (context, index) {
        return DonutTile(
          donutFlavor: smoothiesOnSale[index][0],
          donutPrice: smoothiesOnSale[index][1],
          donutColor: smoothiesOnSale[index][2],
          imageName: smoothiesOnSale[index][3],
        );
      },
    );
  }
}