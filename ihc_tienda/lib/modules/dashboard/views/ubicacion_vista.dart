import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class UbicacionVista extends StatefulWidget {
  const UbicacionVista({super.key});

  @override
  State<UbicacionVista> createState() => _UbicacionVistaState();
}

class _UbicacionVistaState extends State<UbicacionVista> {
  GoogleMapController? _mapController;
  LatLng _posicionActual = const LatLng(-17.7833, -63.1821); // 🌎 Santa Cruz
  LatLng _posicionDestino = const LatLng(-17.7785, -63.1667); // 📍 ejemplo UAGRM

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          //  Mapa principal
          GoogleMap(
            initialCameraPosition: CameraPosition(
              target: _posicionActual,
              zoom: 14,
            ),
            markers: {
              Marker(
                markerId: const MarkerId('actual'),
                position: _posicionActual,
                infoWindow: const InfoWindow(title: "Ubicación Actual"),
                icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
              ),
              Marker(
                markerId: const MarkerId('local'),
                position: _posicionDestino,
                infoWindow: const InfoWindow(title: "Local"),
                icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueYellow),
              ),
            },
            polylines: {
              Polyline(
                polylineId: const PolylineId('ruta'),
                color: Colors.orange,
                width: 4,
                points: [_posicionActual, _posicionDestino],
              ),
            },
            onMapCreated: (controller) {
              _mapController = controller;
            },
          ),

          // Panel inferior
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(0, -2),
                  ),
                ],
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  // Línea decorativa superior
                  Container(
                    height: 4,
                    width: 40,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Botón confirmar ubicación
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black87,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      minimumSize: const Size(double.infinity, 45),
                    ),
                    onPressed: () {
                      Navigator.pop(context, "Av. Principal 123 - Santa Cruz");
                    },
                    child: const Text(
                      "Confirmar Ubicación",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Tarjeta con ubicaciones
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        //  Ubicación Actual
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.location_on, color: Colors.red),
                            const SizedBox(width: 8),
                            const Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Ubicación Actual",
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: 2),
                                  Text(
                                    "2972 Segundo Anillo, Av. Brasil #548",
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: Colors.black54,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Text(
                              "15.1 km",
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: Colors.black54,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 10),
                        const Divider(height: 10, color: Color(0xFFE0E0E0)),

                        // 🔸 Local
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.store, color: Colors.amber),
                            const SizedBox(width: 8),
                            const Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Local",
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: 2),
                                  Text(
                                    "UAGRM - Av. Busch #1903, Santa Cruz",
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: Colors.black54,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
