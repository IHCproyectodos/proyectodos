import 'package:flutter/material.dart';
import '../../../core/theme/style.dart';
import '../widgets/tarjeta_de_productos.dart';

class FrutasView extends StatelessWidget {
  final Function(Map<String, dynamic>) onAdd;

  const FrutasView({super.key, required this.onAdd});

  @override
  Widget build(BuildContext context) {
    final frutas = [
      {
        "image": "assets/images/frutas.png",
        "name": "Manzana Roja (Kg)",
        "price": 12.0,
        "tag": "Frutas",
      },
      {
        "image": "assets/images/verdura.png",
        "name": "Lechuga Romana Fresca",
        "price": 8.0,
        "tag": "Verduras",
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const BouncingScrollPhysics(),
      itemCount: frutas.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.75,
      ),
      itemBuilder: (_, i) {
        final p = frutas[i];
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
