import 'package:flutter/material.dart';
import 'package:ihc_tienda/modules/dashboard/views/ubicacion_vista.dart';
import 'package:ihc_tienda/modules/dashboard/widgets/panel_pago.dart';
import '../../../core/theme/style.dart';

class CheckoutPanel extends StatelessWidget {
  final List<Map<String, dynamic>> cartItems;
  final double subtotal;
  final VoidCallback onClose;

  const CheckoutPanel({
    super.key,
    required this.cartItems,
    required this.subtotal,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    final double envio = 10.0;
    final double total = subtotal + envio;

    final TextEditingController direccionCtrl = TextEditingController();
    final TextEditingController ciudadCtrl = TextEditingController();
    final TextEditingController telefonoCtrl = TextEditingController();
    final TextEditingController notasCtrl = TextEditingController();

    return Align(
      alignment: Alignment.centerRight,
      child: Material(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(16),
          bottomLeft: Radius.circular(16),
        ),
        child: SizedBox(
          width: MediaQuery.of(context).size.width * 0.85,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 🔹 Encabezado
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Información de Entrega",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, size: 18),
                        onPressed: onClose,
                      ),
                    ],
                  ),
                  const Divider(),

                  // 🧾 Resumen del Pedido
                  Card(
                    color: const Color(0xFFFFFFFF),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: const BorderSide(
                        color: Color.fromARGB(255, 180, 180, 180),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Center(
                            child: Text(
                              "Resumen del Pedido",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),

                          // Lista de productos
                          ...cartItems.map((item) {
                            final String nombre =
                                (item["name"] ?? "Producto sin nombre")
                                    .toString();
                            final double precio = (item["price"] is num)
                                ? (item["price"] as num).toDouble()
                                : double.tryParse(
                                        item["price"]?.toString() ?? "0",
                                      ) ??
                                      0;
                            final int cantidad = (item["quantity"] is int)
                                ? item["quantity"]
                                : int.tryParse(
                                        item["quantity"]?.toString() ?? "0",
                                      ) ??
                                      0;
                            final double totalItem = precio * cantidad;

                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 2.0,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    nombre,
                                    style: const TextStyle(fontSize: 11.5),
                                  ),
                                  Text(
                                    "Bs ${totalItem.toStringAsFixed(2)}",
                                    style: const TextStyle(fontSize: 11.5),
                                  ),
                                ],
                              ),
                            );
                          }),

                          const Divider(height: 14),
                          _resumenRow("Subtotal", subtotal),
                          _resumenRow("Envío", envio),
                          const Divider(height: 14),
                          _resumenRow("Total", total, bold: true),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // 🚚 Información de Entrega
                  const Text(
                    "Información de Entrega",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                  const SizedBox(height: 10),

                  // 🔹 Campo Dirección con botón "Marcar ubicación"
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Campo de texto
                      Expanded(
                        flex: 4,
                        child: TextField(
                          controller: direccionCtrl,
                          decoration: InputDecoration(
                            labelText: "Dirección",
                            hintText: "Av. Principal 123 - Santa Cruz",
                            labelStyle: const TextStyle(fontSize: 11),
                            hintStyle: const TextStyle(
                              fontSize: 11,
                              color: Colors.black38,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            filled: true,
                            fillColor: const Color(0xFFF8F6FF),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 8,
                            ),
                          ),
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                      const SizedBox(width: 8),

                      // Botón del mapa
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            "Marcar\nubicación",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.w600,
                              height: 1.2,
                            ),
                          ),
                          const SizedBox(height: 3),
                          InkWell(
                            borderRadius: BorderRadius.circular(8),
                            onTap: () async {
                              final direccionSeleccionada =
                                  await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => const UbicacionVista(),
                                    ),
                                  );
                              if (direccionSeleccionada != null) {
                                direccionCtrl.text = direccionSeleccionada;
                              }
                            },
                            child: Container(
                              padding: const EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.black26),
                                borderRadius: BorderRadius.circular(8),
                                color: Colors.grey.shade100,
                              ),
                              child: const Icon(
                                Icons.map,
                                size: 20,
                                color: Colors.black54,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),
                  _buildField("Ciudad", ciudadCtrl, Icons.location_city),
                  _buildField("Teléfono", telefonoCtrl, Icons.phone),
                  _buildField(
                    "Notas adicionales (opcional)",
                    notasCtrl,
                    Icons.note_alt_outlined,
                  ),

                  const SizedBox(height: 8),

                  // 🔹 Tiempo estimado
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8EAF6),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: const [
                        Icon(Icons.timer, color: Color(0xFF303F9F), size: 18),
                        SizedBox(width: 8),
                        Text(
                          "Tiempo estimado de entrega: 35 - 60 minutos",
                          style: TextStyle(fontSize: 11),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Boton de proceder al checkout (ahora va al panel de pago)
                  SizedBox(
                    width: double.infinity,
                    height: 36,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => PanelPago(
                              cartItems: cartItems,
                              subtotal: subtotal,
                              onClose: () => Navigator.pop(context),
                            ),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 12, 8, 67),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        "Proceder al Checkout",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }


  // 🔸 Fila resumen subtotal/envío/total
  Widget _resumenRow(String label, double value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: bold ? FontWeight.bold : FontWeight.w400,
            ),
          ),
          Text(
            "Bs ${value.toStringAsFixed(2)}",
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: bold ? FontWeight.bold : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  // 🔸 Campos de texto reutilizables
  Widget _buildField(
    String label,
    TextEditingController controller,
    IconData icon,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, size: 18),
          labelStyle: const TextStyle(fontSize: 11),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 8,
          ),
        ),
        style: const TextStyle(fontSize: 12),
      ),
    );
  }
}
