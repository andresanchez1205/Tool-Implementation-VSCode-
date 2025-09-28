import 'package:flutter/material.dart';
import 'package:DonutApp/util/donut_tile.dart';

class PizzaTab extends StatelessWidget {
  // list of pizzas
  final List pizzasOnSale = [
    // [ pizzaFlavor, pizzaPrice, pizzaColor, imageName ]
    ["Margherita", "190", Colors.orange, "lib/images/pizza.png"],
    ["Mushrooms", "210", Colors.red, "lib/images/pizza (1).png"],
    ["Extra Cheese", "235", Colors.green, "lib/images/pizza (2).png"],
    ["Vegan", "275", Colors.yellow, "lib/images/pizza (3).png"],
  ];

  PizzaTab({super.key});

 @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: pizzasOnSale.length,
      padding: EdgeInsets.all(12),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1 / 1.5,
      ),
      itemBuilder: (context, index) {
        return DonutTile(
          donutFlavor: pizzasOnSale[index][0],
          donutPrice: pizzasOnSale[index][1],
          donutColor: pizzasOnSale[index][2],
          imageName: pizzasOnSale[index][3],
        );
      },
    );
  }
}