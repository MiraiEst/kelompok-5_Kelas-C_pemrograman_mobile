import 'package:flutter/material.dart';

import 'library_colors.dart';

/// Kartu kecil berisi satu angka statistik.
class StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const StatCard({super.key, required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      decoration: BoxDecoration(
        color: LibraryColors.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: LibraryColors.border),
      ),
      child: Column(
        children: [
          Icon(icon, color: LibraryColors.gold, size: 22),
          const SizedBox(height: 8),
          FittedBox(
            child: Text(value,
                style: LibraryColors.serif.copyWith(fontSize: 18, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 2),
          Text(label,
              textAlign: TextAlign.center,
              style: const TextStyle(color: LibraryColors.inkSoft, fontSize: 11)),
        ],
      ),
    );
  }
}
