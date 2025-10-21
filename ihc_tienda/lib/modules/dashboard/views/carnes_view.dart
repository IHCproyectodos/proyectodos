import 'package:flutter/material.dart';
import '../../../core/theme/style.dart';
import '../widgets/tarjeta_de_productos.dart';

class CarnesView extends StatelessWidget {
  final Function(Map<String, dynamic>) onAdd;

  const CarnesView({super.key, required this.onAdd});

  @override
  Widget build(BuildContext context) {
    final carnes = [
      {
        "image": "assets/images/carne.png",
        "name": "Pollo Entero 1.8Kg",
        "price": 24.0,
        "tag": "Carnes",
      },
      {
        "image": "assets/images/carne.png",
        "name": "Carne de Res Premium",
        "price": 42.0,
        "tag": "Carnes",
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const BouncingScrollPhysics(),
      itemCount: carnes.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.75,
      ),
      itemBuilder: (_, i) {
        final p = carnes[i];
        return ProductCard(
          image: p["image"].toString(),
          name: p["name"].toString(),
          precio: "Bs ${p["price"]}",
          tag: p["tag"].toString(),
          onAdd: () => onAdd(p),
        );
      },
    );
  }
}
