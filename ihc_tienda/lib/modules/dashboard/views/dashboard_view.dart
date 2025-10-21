
// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import '../../../core/theme/style.dart';
// import '../widgets/category_chip.dart';
// import '../widgets/custom_drawer.dart';
// import '../widgets/product_card.dart';
// import '../widgets/shopping_card.dart'; // 👈 Nuevo panel separado

// class DashboardView extends StatefulWidget {
//   const DashboardView({super.key});

//   @override
//   State<DashboardView> createState() => _DashboardViewState();
// }

// class _DashboardViewState extends State<DashboardView> {
//   int selectedCategory = 0;

//   // 🏷️ Categorías con íconos FontAwesome
//   final List<Map<String, dynamic>> categories = [
//     {"name": "Todos", "icon": FontAwesomeIcons.cartShopping},
//     {"name": "Frutas y Verduras", "icon": FontAwesomeIcons.appleWhole},
//     {"name": "Lácteos", "icon": FontAwesomeIcons.bottleWater},
//     {"name": "Carnes", "icon": FontAwesomeIcons.drumstickBite},
//     {"name": "Snacks", "icon": FontAwesomeIcons.cookieBite},
//   ];

//   // 🧃 Productos simulados
//   final List<Map<String, dynamic>> products = [
//     {
//       "image": "assets/images/quesos.png",
//       "name": "Queso Manchego",
//       "price": 70.0,
//       "tag": "Lácteos",
//     },
//     {
//       "image": "assets/images/verdura.png",
//       "name": "Lechuga Romana Fresca",
//       "price": 78.0,
//       "tag": "Frutas y Verduras",
//     },
//     {
//       "image": "assets/images/quesos.png",
//       "name": "Yogurt Pil Fresa 1L",
//       "price": 9.0,
//       "tag": "Lácteos",
//     },
//     {
//       "image": "assets/images/carne.png",
//       "name": "Pollo Entero 1.8Kg",
//       "price": 24.0,
//       "tag": "Carnes",
//     },
//   ];

//   // 🧺 Lista dinámica del carrito
//   List<Map<String, dynamic>> cartItems = [];

//   // ➕ Añadir producto al carrito
//   void addToCart(Map<String, dynamic> product) {
//     setState(() {
//       final existing =
//           cartItems.indexWhere((item) => item["name"] == product["name"]);
//       if (existing != -1) {
//         cartItems[existing]["quantity"] += 1;
//       } else {
//         cartItems.add({...product, "quantity": 1});
//       }
//     });
//   }

//   // 💰 Calcular subtotal
//   double get subtotal => cartItems.fold(
//       0, (sum, item) => sum + (item["price"] as double) * item["quantity"]);

//   // 🟣 Muestra el carrito como panel lateral (usa el widget externo)
//   void showCartPanel() {
//     showGeneralDialog(
//       context: context,
//       barrierDismissible: true,
//       barrierLabel: '',
//       barrierColor: Colors.black.withOpacity(0.3),
//       transitionDuration: const Duration(milliseconds: 300),
//       pageBuilder: (_, __, ___) {
//         return ShoppingCartPanel(
//           cartItems: cartItems,
//           subtotal: subtotal,
//           onClose: () => Navigator.pop(context),
//         );
//       },
//       transitionBuilder: (_, anim, __, child) {
//         return SlideTransition(
//           position: Tween(
//             begin: const Offset(1, 0),
//             end: Offset.zero,
//           ).animate(CurvedAnimation(parent: anim, curve: Curves.easeOut)),
//           child: child,
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       drawer: const CustomDrawer(),
//       backgroundColor: const Color(0xFFF5F5F5),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(defaultPadding),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // 🛍️ Logo + Carrito lateral
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Image.asset('assets/images/logoSuperApp2.png', height: 45),
//                   Stack(
//                     alignment: Alignment.topRight,
//                     children: [
//                       IconButton(
//                         icon: const Icon(Icons.shopping_cart_outlined,
//                             color: primaryColor, size: 26),
//                         onPressed: showCartPanel,
//                       ),
//                       if (cartItems.isNotEmpty)
//                         Positioned(
//                           right: 6,
//                           top: 6,
//                           child: Container(
//                             height: 16,
//                             width: 16,
//                             decoration: const BoxDecoration(
//                               color: Colors.red,
//                               shape: BoxShape.circle,
//                             ),
//                             child: Center(
//                               child: Text(
//                                 "${cartItems.length}",
//                                 style: const TextStyle(
//                                   color: Colors.white,
//                                   fontSize: 10,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                     ],
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 16),

//               // 🔍 Buscador
//               Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 12),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(20),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.05),
//                       blurRadius: 6,
//                       offset: const Offset(0, 3),
//                     ),
//                   ],
//                 ),
//                 child: const TextField(
//                   decoration: InputDecoration(
//                     icon: Icon(Icons.search, color: mutedForeground),
//                     hintText: "Buscar productos...",
//                     border: InputBorder.none,
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 16),

//               // 🏷️ Categorías con íconos
//               SizedBox(
//                 height: 40,
//                 child: ListView.builder(
//                   scrollDirection: Axis.horizontal,
//                   itemCount: categories.length,
//                   itemBuilder: (context, index) {
//                     final c = categories[index];
//                     return CategoryChip(
//                       label: c["name"]!,
//                       icon: c["icon"],
//                       isSelected: selectedCategory == index,
//                       onTap: () => setState(() => selectedCategory = index),
//                     );
//                   },
//                 ),
//               ),
//               const SizedBox(height: 20),

//               // 🧃 Grid de productos
//               GridView.builder(
//                 shrinkWrap: true,
//                 physics: const NeverScrollableScrollPhysics(),
//                 itemCount: products.length,
//                 gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                   crossAxisCount:
//                       MediaQuery.of(context).size.width > 600 ? 3 : 2,
//                   crossAxisSpacing: 12,
//                   mainAxisSpacing: 12,
//                   childAspectRatio:
//                       MediaQuery.of(context).size.width > 600 ? 0.9 : 0.75,
//                 ),
//                 itemBuilder: (context, index) {
//                   final p = products[index];
//                   return ProductCard(
//                     image: p["image"],
//                     name: p["name"],
//                     price: "Bs ${p["price"]}",
//                     tag: p["tag"],
//                     onAdd: () => addToCart(p),
//                   );
//                 },
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../core/theme/style.dart';
import '../widgets/menu_lateral.dart';
import '../widgets/category_chip.dart';
import '../widgets/panel_carrito.dart';
import 'frutas_view.dart';
import 'lacteos_view.dart';
import 'carnes_view.dart';
import 'todos_view.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  int selectedCategory = 0;
  List<Map<String, dynamic>> cartItems = [];

  final List<Map<String, dynamic>> categories = [
    {"name": "Todos", "icon": FontAwesomeIcons.cartShopping},
    {"name": "Frutas y Verduras", "icon": FontAwesomeIcons.appleWhole},
    {"name": "Lácteos", "icon": FontAwesomeIcons.bottleWater},
    {"name": "Carnes", "icon": FontAwesomeIcons.drumstickBite},
  ];

  void addToCart(Map<String, dynamic> product) {
    setState(() {
      final existing = cartItems.indexWhere((p) => p["name"] == product["name"]);
      if (existing != -1) {
        cartItems[existing]["quantity"] += 1;
      } else {
        cartItems.add({...product, "quantity": 1});
      }
    });
  }

  double get subtotal => cartItems.fold(
      0, (sum, item) => sum + (item["price"] as double) * item["quantity"]);

  void showCartPanel() {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: '',
      barrierColor: Colors.black.withOpacity(0.3),
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (_, __, ___) {
        return ShoppingCartPanel(
          cartItems: cartItems,
          subtotal: subtotal,
          onClose: () => Navigator.pop(context),
        );
      },
      transitionBuilder: (_, anim, __, child) {
        return SlideTransition(
          position: Tween(begin: const Offset(1, 0), end: Offset.zero)
              .animate(CurvedAnimation(parent: anim, curve: Curves.easeOut)),
          child: child,
        );
      },
    );
  }


  // 🔹 Render dinámico según categoría
  Widget _buildCategoryView() {
    switch (selectedCategory) {
      case 1:
        return FrutasView(onAdd: addToCart);
      case 2:
        return LacteosView(onAdd: addToCart);
      case 3:
        return CarnesView(onAdd: addToCart);
      default:
        return TodosView(onAdd: addToCart);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const CustomDrawer(),
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(defaultPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🛍️ Cabecera con logo y carrito
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset('assets/images/logoSuperApp2.png', height: 45),
                  Stack(
                    alignment: Alignment.topRight,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.shopping_cart_outlined,
                            color: primaryColor, size: 26),
                        onPressed: showCartPanel,
                      ),
                      if (cartItems.isNotEmpty)
                        Positioned(
                          right: 6,
                          top: 6,
                          child: Container(
                            height: 16,
                            width: 16,
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                "${cartItems.length}",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // 🔍 Buscador
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    icon: Icon(Icons.search, color: mutedForeground),
                    hintText: "Buscar productos...",
                    border: InputBorder.none,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // 🏷️ Categorías
              SizedBox(
                height: 40,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    final c = categories[index];
                    return CategoryChip(
                      label: c["name"],
                      icon: c["icon"],
                      isSelected: selectedCategory == index,
                      onTap: () => setState(() => selectedCategory = index),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),

              // 🧃 Contenido dinámico
              Expanded(child: _buildCategoryView()),
            ],
          ),
        ),
      ),
    );
  }
}


