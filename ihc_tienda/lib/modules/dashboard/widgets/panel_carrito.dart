import 'package:flutter/material.dart';
import 'package:ihc_tienda/modules/dashboard/widgets/panel_checkout.dart';

import '../../../core/theme/style.dart';

class ShoppingCartPanel extends StatelessWidget {
  final List<Map<String, dynamic>> cartItems;
  final double subtotal;
  final VoidCallback onClose;

  const ShoppingCartPanel({
    super.key,
    required this.cartItems,
    required this.subtotal,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Material(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(16),
          bottomLeft: Radius.circular(16),
        ),
        child: SizedBox(
          width: MediaQuery.of(context).size.width * 0.8,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                // 🔹 Encabezado
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Carrito de Compras",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13, // 🔹 más pequeño
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, size: 18), // 🔹 más pequeño
                      onPressed: onClose,
                    ),
                  ],
                ),
                const Divider(),

                // 🧺 Lista de productos
                Expanded(
                  child: cartItems.isEmpty
                      ? const Center(
                          child: Text(
                            "Tu carrito está vacío 🛒",
                            style: TextStyle(
                              fontSize: 11, // 🔹 reducido
                              color: mutedForeground,
                            ),
                          ),
                        )
                      : ListView.builder(
                          itemCount: cartItems.length,
                          itemBuilder: (context, index) {
                            final item = cartItems[index];

                            /// informaciond e entrega
                            return ListTile(
                              dense: true,
                              leading:
                                  (item["image"] != null &&
                                      item["image"] is String &&
                                      item["image"] != "")
                                  ? Image.asset(
                                      item["image"]!,
                                      height: 35,
                                      fit: BoxFit.cover,
                                    )
                                  : const Icon(
                                      Icons.image_not_supported,
                                      size: 35,
                                      color: Colors.grey,
                                    ),
                              title: Text(
                                (item["name"] ?? "Producto sin nombre")
                                    .toString(),
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              subtitle: Text(
                                "${item["quantity"] ?? 0}x  Bs ${(item["price"] ?? 0)}",
                                style: const TextStyle(
                                  fontSize: 10,
                                  color: mutedForeground,
                                ),
                              ),
                              trailing: Text(
                                "Bs ${((item["price"] ?? 0) * (item["quantity"] ?? 0)).toStringAsFixed(2)}",
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 11,
                                ),
                              ),
                            );
                          },
                        ),
                ),

                const Divider(),

                // 💰 Totales
                if (cartItems.isNotEmpty) ...[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Subtotal", style: TextStyle(fontSize: 11)),
                      Text(
                        "Bs ${subtotal.toStringAsFixed(2)}",
                        style: const TextStyle(fontSize: 11),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Envío gratis en compras mayores a Bs120",
                    style: TextStyle(fontSize: 9, color: mutedForeground),
                  ),
                  const SizedBox(height: 10),
                  const Divider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Total",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                      Text(
                        "Bs ${subtotal.toStringAsFixed(2)}",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),

                  // 🟣 Botón Checkout
                  SizedBox(
                    width: double.infinity,
                    height: 30, // 🔹 botón más pequeño
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => CheckoutPanel(
                              cartItems: cartItems,
                              subtotal: subtotal,
                              onClose: () => Navigator.pop(context),
                            ),
                          ),
                        );
                      },

                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 12, 8, 67),
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        "Proceder al Checkout",
                        style: TextStyle(
                          fontSize: 12, // 🔹 texto del botón más pequeño
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
