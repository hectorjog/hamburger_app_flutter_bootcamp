import 'package:flutter/material.dart';
import '../../core/app_colores.dart';

class OnboardingPageWidget extends StatelessWidget {
  final String title;
  final String imagePath;
  final bool isDeliveryDriver;//para la pantalla del ombiarding 3

  const OnboardingPageWidget({
    Key? key,
    required this.title,
    required this.imagePath,
    this.isDeliveryDriver = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      //mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Título con fuente gruesa y centrado
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 90.0),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'DM Sans',
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AppColores.textBlack,
              height: 1.2,
            ),
          ),
        ),
        const SizedBox(height: 150),

        // Imagen Principal adaptable
        Flexible(
          child: isDeliveryDriver
          // Construcción del Círculo (Opción B - UI Nativa) para el repartidor
              ? Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.red, width: 5.0),
            ),
            child: ClipOval(
              child: Image.asset(imagePath, fit: BoxFit.contain),
            ),
          )
          // Imagen normal para la pantalla 1 y 2
              : Image.asset(imagePath, fit: BoxFit.contain),
        ),
      ],
    );
  }
}