import 'package:flutter/material.dart';
import 'package:DonutApp/util/donut_tile.dart';

class BurgerTab extends StatelessWidget {
  // list of burgersd
  final List burgersOnSale = [
    // [ burgerFlavor, burgerPrice, burgerColor, imageName ]
    ["Doble Meat", "250", Colors.brown, "lib/images/burguer.png"],
    ["WCombo", "215", Colors.green, "lib/images/comida-rapida.png"],
    ["ChoriBurger", "195", Colors.purple, "lib/images/hamburguesa (1).png"],
    ["GuacaBurger", "280", Colors.brown, "lib/images/hamburguesa.png"],
  ];

  BurgerTab({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: burgersOnSale.length,
      padding: EdgeInsets.all(12),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1 / 1.5,
      ),
      itemBuilder: (context, index) {
        return DonutTile(
          donutFlavor: burgersOnSale[index][0],
          donutPrice: burgersOnSale[index][1],
          donutColor: burgersOnSale[index][2],
          imageName: burgersOnSale[index][3],
        );
      },
    );
  }
}