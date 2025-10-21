import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../core/theme/style.dart';

class CategoryChip extends StatelessWidget {
  final String label;          // 🔹 Texto del chip (ej: "Frutas y Verduras")
  final bool isSelected;       // 🔹 Define si el chip está activo o no
  final VoidCallback onTap;    // 🔹 Acción al presionar el chip
  final IconData? icon;        // 🔹 Ícono de FontAwesome (opcional)

  const CategoryChip({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? primaryColor : Colors.white,
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(
            color: isSelected ? primaryColor : mutedForeground.withOpacity(0.3),
          ),
          boxShadow: [
            if (isSelected)
              BoxShadow(
                color: primaryColor.withOpacity(0.25),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // ✅ Muestra el ícono si se pasa uno
            if (icon != null) ...[
              FaIcon(
                icon,
                color: isSelected ? Colors.white : primaryColor,
                size: 14,
              ),
              const SizedBox(width: 6),
            ],

            // ✅ Texto del chip
            Text(
              label,
              style: TextStyle(
                fontFamily: defaultFont,
                color: isSelected ? Colors.white : primaryColor,
                fontWeight: FontWeight.w500,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
