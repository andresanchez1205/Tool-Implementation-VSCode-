// lib/util/donut_tile.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/cart_model.dart';

class DonutTile extends StatelessWidget {
  final String donutFlavor;
  final String donutPrice;
  final MaterialColor donutColor; // ahora uso MaterialColor para poder usar donutColor[50], [100], etc.
  final String imageName;

  final double borderRadius = 12;

  DonutTile({
    super.key,
    required this.donutFlavor,
    required this.donutPrice,
    required this.donutColor,
    required this.imageName,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Container(
        decoration: BoxDecoration(
          color: donutColor[50],
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // precio en la esquina superior der
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: donutColor[100],
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(borderRadius),
                      topRight: Radius.circular(borderRadius),
                    ),
                  ),
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    '\$$donutPrice',
                    style: TextStyle(
                      color: donutColor[800],
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
              ],
            ),

            // espacio vertical pequeño
            const SizedBox(height: 8),

            // imagen con padding (como en segundo)
            GestureDetector(
              onTap: () async {
                int quantity = 1;
                await showDialog(
                  context: context,
                  builder: (context) {
                    return StatefulBuilder(
                      builder: (context, setState) {
                        return AlertDialog(
                          title: Text('¿Cuántas donas quieres agregar?'),
                          content: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (donutDescriptions[donutFlavor] != null) ...[
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 12.0),
                                  child: Text(
                                    donutDescriptions[donutFlavor]!,
                                    style: TextStyle(
                                      fontSize: 15,
                                      color: Colors.grey[700],
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ],
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  IconButton(
                                    icon: Icon(Icons.remove),
                                    onPressed: () {
                                      if (quantity > 1) setState(() => quantity--);
                                    },
                                  ),
                                  Text('$quantity', style: TextStyle(fontSize: 20)),
                                  IconButton(
                                    icon: Icon(Icons.add),
                                    onPressed: () {
                                      setState(() => quantity++);
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text('Cancelar'),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                final cart = Provider.of<CartModel>(context, listen: false);
                                for (int i = 0; i < quantity; i++) {
                                  cart.addItem(
                                    Donut(
                                      flavor: donutFlavor,
                                      price: double.tryParse(donutPrice) ?? 0,
                                      image: imageName,
                                      color: donutColor,
                                    ),
                                  );
                                }
                                Navigator.pop(context);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('$donutFlavor añadida al carrito')),
                                );
                              },
                              child: Text('Agregar'),
                            ),
                          ],
                        );
                      },
                    );
                  },
                );
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 36.0, vertical: 16),
                child: Image.asset(imageName, height: 420, width: 420),
              ),
            ),

            // sabor + marca
            Center(
              child: Column(
                children: [
                  Text(
                    donutFlavor,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'El Rincon de la Delicia',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            // fila con icono de favorito y botón de agregar
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(Icons.favorite, color: Colors.pink[400]),
                  IconButton(
                    icon: Icon(Icons.add, color: Colors.grey[800]),
                    onPressed: () {
                      final donut = Donut(
                        flavor: donutFlavor,
                        price: double.tryParse(donutPrice) ?? 0,
                        image: imageName,
                        color: donutColor,
                      );
                      Provider.of<CartModel>(context, listen: false).addItem(donut);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('$donutFlavor añadida al carrito')),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // descripciones de las donas
  final Map<String, String> donutDescriptions = {
    'Choco Classic': 'Dona con chocolate',
    'The Rainbow': 'Dona cubierta de glaseado de fresa y chispas.',
    'Red Velvet': 'Dona hecha de terciopelo rojo.',
    'Taro Donut': 'Dona con glaseado de taro.',
  };

  //descripciones de las hamburguesas
  final Map<String, String> burgerDescriptions = {
    'Doble Meat': 'Hamburguesa con doble carne, queso, lechuga, tomate y cebolla.',
    'WCombo': 'Hamburguesa con queso, tocino, lechuga, tomate y una bebida 500mL.',
    'Chori Burger': 'Hamburguesa con queso suizo, tomate, lechuga y chorizo.',
    'GuacaBurger': 'Hamburguesa con queso cheddar, aros de cebolla y guacamole.',
  };

//descripciones de los Smoothies
  final Map<String, String> smoothieDescriptions = {
    'Yellow Blast': 'Smoothie de mango.',
    'RodaHot': 'Smoothie de fresas.',
    'Bloody Shot': 'Smoothie de cereza.',
    'Greenahawk': 'Smoothie verde de espinaca y manzana.',
  };

//descripciones de las Pizzas
  final Map<String, String> pizzaDescriptions = {
    'Margherita': 'Pizza con jitomate, mozzarella y peperoni.',
    'Mushroom': 'Pizza con tomate, mozzarella y champiñones.',
    'Extra Cheese': 'Pizza con peperoni, pimiento verde y queso extra.',
    'Veggan': 'Pizza vegana con queso de anacardo y verduras asadas.',
  };

//descripciones de los Hot cakes
  final Map<String, String> hotcakeDescriptions = {
    'Classic': 'Hotcakes clásicos con mantequilla y jarabe.',
    'Eiffel Tower': 'Paquete de 12 hotcakes.',
    'Cutting Tool': 'Hotcakes con helado de fresa y jarabe.',
    'Nutella': 'Hotcakes con Nutella y cerezas.',
  };
}