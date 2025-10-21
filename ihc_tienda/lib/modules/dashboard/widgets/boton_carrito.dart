
import 'package:flutter/material.dart';
import '../../../core/theme/style.dart';

class ShoppingCartButton extends StatelessWidget {
  const ShoppingCartButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topRight,
      children: [
        // 🛒 Nuevo icono de carrito desde assets
        IconButton(
          icon: Image.asset(
            'assets/icons/carrito2.png',
            height: 26,
            width: 26,
            color: Colors.black87, // 🔹 color oscuro (negrito)
          ),
          onPressed: () {},
        ),

        // 🔴 Contador de productos
        Positioned(
          right: 8,
          top: 8,
          child: Container(
            height: 16,
            width: 16,
            decoration: const BoxDecoration(
              color: destructiveColor,
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Text(
                "4",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
