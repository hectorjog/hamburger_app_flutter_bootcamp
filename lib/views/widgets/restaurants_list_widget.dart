import 'package:flutter/material.dart';

class RestaurantList extends StatelessWidget {
  // Lista de datos simulados
  final List<Map<String, String>> restaurants = [
    {
      'name': 'Burger Queen',
      'address': 'Av. Central 123',
      'rating': '4.8',
    },
    {
      'name': 'Classic Burgers',
      'address': 'Calle Gourmet 45',
      'rating': '4.5',
    },
    {
      'name': 'Monster Burger',
      'address': 'Plaza Food 789',
      'rating': '4.7',
    },
  ];

  RestaurantList({super.key});

  @override
  Widget build(BuildContext context) {
    // 📦 SizedBox para la altura de la sección horizontal
    return SizedBox(
      height: 240.0,
      // 📦 ListView.builder Horizontal
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: restaurants.length,
        itemBuilder: (context, index) {
          final rest = restaurants[index];

          // 📦 Container / Card de cada restaurante
          return Container(
            width: 200.0,
            margin: const EdgeInsets.only(right: 16.0, bottom: 8.0, top: 4.0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.0),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. Imagen Hamburguesa (Contenedor superior)
                Container(
                  height: 120,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.amber.shade50,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(16.0),
                    ),
                  ),
                  child: const Center(
                    child: Text(
                      '🍔',
                      style: TextStyle(fontSize: 55),
                    ),
                  ),
                ),

                // 2. Información Inferior (Nombre + Dirección + [Rating y Corazón juntos])
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Nombre
                      Text(
                        rest['name']!,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),

                      // Dirección
                      Text(
                        rest['address']!,
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 12,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),

                      // Fila que junta el Rating (izquierda) y el Corazón (derecha)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Rating estrella
                          Row(
                            children: [
                              const Icon(Icons.star, color: Colors.amber, size: 16),
                              const SizedBox(width: 4),
                              Text(
                                rest['rating']!,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                          // Corazón en la misma línea
                          GestureDetector(
                            onTap: () {
                              // Acción al presionar el corazón
                            },
                            child: const Icon(
                              Icons.favorite_border,
                              color: Colors.red,
                              size: 20,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
