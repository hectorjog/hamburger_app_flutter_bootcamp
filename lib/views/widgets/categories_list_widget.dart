import 'package:flutter/material.dart';

class CategoriesList extends StatelessWidget {
  // 1. Lista de datos (Categorías)
  final List<Map<String, String>> categories = [
    {'name': 'Pizza', 'icon': '🍕'},
    {'name': 'Burger', 'icon': '🍔'},
    {'name': 'Sausage', 'icon': '🌭'},
    {'name': 'Chicken', 'icon': '🍗'},
    {'name': 'Salad', 'icon': '🥗'},
  ];

  CategoriesList({super.key});

  @override
  Widget build(BuildContext context) {
    // 2. SizedBox para darle una altura fija al scroll horizontal
    return SizedBox(
      height: 60.0,
      child: ListView.builder(
        scrollDirection: Axis.horizontal, // 3. Desplazamiento horizontal
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Chip(
              avatar: Text(category['icon']!),
              label: Text(
                category['name']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              backgroundColor: Colors.amber.shade100,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20.0),
              ),
            ),
          );
        },
      ),
    );
  }
}
