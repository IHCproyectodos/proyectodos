import 'package:flutter/material.dart';
import '../../../core/theme/style.dart';
import '../widgets/tarjeta_de_productos.dart';

class TodosView extends StatelessWidget {
  final Function(Map<String, dynamic>) onAdd;

  const TodosView({super.key, required this.onAdd});

  @override
  Widget build(BuildContext context) {
    final productos = [
      {
        "image": "assets/images/frutas.png",
        "name": "Manzana Roja (Kg)",
        "price": 12.0,
        "tag": "Frutas",
      },
      {
      "image": "assets/images/verdura.png",
      "name": "Lechuga Romana Fresca",
      "price": 78.0,
      "tag": "Frutas y Verduras",
      },
      {
        "image": "assets/images/quesos.png",
        "name": "Yogurt Pil Fresa 1L",
        "price": 9.0,
        "tag": "Lácteos",
      },
        {
        "image": "assets/images/quesos.png",
        "name": "Queso Manchego",
        "price": 70.0,
        "tag": "Lácteos",
      },
      {
        "image": "assets/images/carne.png",
        "name": "Pollo Entero 1.8Kg",
        "price": 24.0,
        "tag": "Carnes",
      },

    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const BouncingScrollPhysics(),
      itemCount: productos.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.75,
      ),
      itemBuilder: (_, i) {
        final p = productos[i];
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
