import 'package:flutter/material.dart';
import 'package:ihc_tienda/modules/dashboard/widgets/panel_confirmacion.dart';
import '../../../core/theme/style.dart';

class PanelPago extends StatefulWidget {
  final List<Map<String, dynamic>> cartItems;
  final double subtotal;
  final VoidCallback onClose;

  const PanelPago({
    super.key,
    required this.cartItems,
    required this.subtotal,
    required this.onClose,
  });

  @override
  State<PanelPago> createState() => _PanelPagoState();
}

class _PanelPagoState extends State<PanelPago> {
  String metodoSeleccionado = "Tarjeta";
  final TextEditingController numeroTarjetaCtrl = TextEditingController();
  final TextEditingController fechaCtrl = TextEditingController();
  final TextEditingController nombreCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final double envio = 10.0;
    final double total = widget.subtotal + envio;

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
                        "Método de Pago",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, size: 18),
                        onPressed: widget.onClose,
                      ),
                    ],
                  ),
                  const Divider(),

                  // 🧾 Resumen del Pedido
                  Card(
                    color: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: const BorderSide(color: Color(0xFFD9D9D9)),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        children: [
                          const Text(
                            "Resumen del Pedido",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 8),
                          ...widget.cartItems.map((item) {
                            final nombre = item["name"] ?? "Producto";
                            final precio = (item["price"] ?? 0).toDouble();
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  nombre,
                                  style: const TextStyle(fontSize: 11),
                                ),
                                Text(
                                  "Bs ${precio.toStringAsFixed(2)}",
                                  style: const TextStyle(fontSize: 11),
                                ),
                              ],
                            );
                          }),
                          const Divider(),
                          _resumenRow("Subtotal", widget.subtotal),
                          _resumenRow("Envío", envio),
                          const Divider(),
                          _resumenRow("Total", total, bold: true),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "Método de Pago",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                  const SizedBox(height: 10),

                  // 💳 Métodos de pago
                  _botonMetodo("Tarjeta de Crédito/Débito", "Tarjeta"),
                  _botonMetodo("Efectivo", "Efectivo"),
                  _botonMetodo("Código QR (Transferencia)", "QR"),

                  const SizedBox(height: 16),

                  // 💡 Mensajes dinámicos según el método
                  if (metodoSeleccionado == "Efectivo")
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF9C4), // Amarillo claro
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        "Pagarás en efectivo al momento de la entrega. "
                        "Asegúrate de tener el monto exacto o cambio disponible.",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.black87,
                          height: 1.3,
                        ),
                      ),
                    ),

                  if (metodoSeleccionado == "QR")
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF9C4),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.qr_code_2, color: Colors.black, size: 50),
                          SizedBox(height: 8),
                          Text(
                            "Se generará un código QR para realizar la transferencia "
                            "una vez confirmada la orden.",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.black87,
                              height: 1.3,
                            ),
                          ),
                        ],
                      ),
                    ),

                  // 🔹 Formulario de pago (solo si eligió Tarjeta)
                  if (metodoSeleccionado == "Tarjeta") ...[
                    _buildField(
                      "Número de Tarjeta",
                      numeroTarjetaCtrl,
                      Icons.credit_card,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: _buildField(
                            "MM/AA",
                            fechaCtrl,
                            Icons.date_range,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _buildField(
                            "CVV",
                            TextEditingController(),
                            Icons.lock,
                          ),
                        ),
                      ],
                    ),
                    _buildField(
                      "Nombre en la Tarjeta",
                      nombreCtrl,
                      Icons.person,
                    ),
                  ],

                  const SizedBox(height: 10),

                  // 🟣 Botones de acción
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.black26),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text("Volver"),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (_) => PanelConfirmacion(
                                  numeroPedido:
                                      "0452ENURU", // puedes generar uno dinámico luego
                                  onCerrar: () {
                                    Navigator.pop(
                                      context,
                                    ); // cerrar confirmación
                                    Navigator.pop(context); // volver al carrito
                                  },
                                ),
                              ),
                            );
                          },

                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(
                              255,
                              12,
                              8,
                              67,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            "Confirmar Pedido",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // 🔸 Botón de selección de método (ancho completo)
  Widget _botonMetodo(String texto, String metodo) {
    final bool activo = metodoSeleccionado == metodo;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: SizedBox(
        width: double.infinity,
        height: 45,
        child: OutlinedButton.icon(
          icon: Icon(
            metodo == "Tarjeta"
                ? Icons.credit_card
                : metodo == "Efectivo"
                ? Icons.payments
                : Icons.qr_code_2,
            color: activo ? Colors.white : Colors.black87,
            size: 18,
          ),
          label: Text(
            texto,
            style: TextStyle(
              color: activo ? Colors.white : Colors.black87,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
          onPressed: () => setState(() => metodoSeleccionado = metodo),
          style: OutlinedButton.styleFrom(
            backgroundColor: activo
                ? const Color.fromARGB(255, 12, 8, 67)
                : Colors.white,
            side: BorderSide(
              color: activo
                  ? const Color.fromARGB(255, 12, 8, 67)
                  : Colors.grey.shade400,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          ),
        ),
      ),
    );
  }

  Widget _resumenRow(String label, double value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: bold ? FontWeight.bold : FontWeight.w400,
            ),
          ),
          Text(
            "Bs ${value.toStringAsFixed(2)}",
            style: TextStyle(
              fontSize: 11,
              fontWeight: bold ? FontWeight.bold : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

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
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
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
