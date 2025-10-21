import 'package:flutter/material.dart';
import '../../../core/theme/style.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(defaultPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔹 Encabezado
              Row(
                children: const [
                  CircleAvatar(
                    radius: 26,
                    backgroundColor: primaryColor,
                    child: Text(
                      "JH",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(width: 12),
                  Text(
                    "Jhoany Flores",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: primaryColor,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),

              // 📦 Opciones de menú
              DrawerItem(
                icon: Icons.home_outlined,
                label: "Inicio",
                onTap: () => Navigator.pop(context),
              ),
              DrawerItem(
                icon: Icons.shopping_bag_outlined,
                label: "Mis pedidos",
                onTap: () {},
              ),
              DrawerItem(
                icon: Icons.favorite_outline,
                label: "Favoritos",
                onTap: () {},
              ),
              DrawerItem(
                icon: Icons.notifications_none,
                label: "Notificaciones",
                onTap: () {},
              ),
              const Divider(height: 30),
              DrawerItem(
                icon: Icons.settings_outlined,
                label: "Configuración",
                onTap: () {},
              ),
              DrawerItem(
                icon: Icons.logout,
                label: "Cerrar sesión",
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DrawerItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const DrawerItem({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: primaryColor),
      title: Text(
        label,
        style: const TextStyle(
          fontFamily: defaultFont,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
      onTap: onTap,
      contentPadding: EdgeInsets.zero,
    );
  }
}
