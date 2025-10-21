import 'package:flutter/material.dart';
import '../../../core/theme/style.dart';
import '../widgets/tarjeta_de_productos.dart';

class LacteosView extends StatelessWidget {
  final Function(Map<String, dynamic>) onAdd;

  const LacteosView({super.key, required this.onAdd});

  @override
  Widget build(BuildContext context) {
    final lacteos = [
      {
        "image": "assets/images/quesos.png",
        "name": "Queso Manchego",
        "price": 70.0,
        "tag": "Lácteos",
      },
      {
        "image": "assets/images/quesos.png",
        "name": "Yogurt Pil Fresa 1L",
        "price": 9.0,
        "tag": "Lácteos",
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const BouncingScrollPhysics(),
      itemCount: lacteos.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.75,
      ),
      itemBuilder: (_, i) {
        final p = lacteos[i];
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
