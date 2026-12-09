import 'package:material_ui/material_ui.dart';

import '../../models/gempa.dart';
import 'format.dart';

/// Satu baris di daftar gempa terkini.
class GempaListItem extends StatelessWidget {
  const GempaListItem({super.key, required this.gempa});

  final Gempa gempa;

  @override
  Widget build(BuildContext context) {
    final warna = warnaMagnitudo(gempa.magnitudo);
    final text = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF131C2E),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: warna.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              gempa.magnitudo.toStringAsFixed(1),
              style: text.titleMedium?.copyWith(color: warna, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  gempa.wilayah,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: text.bodyLarge?.copyWith(color: Colors.white, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(
                  '${gempa.tanggal} · ${gempa.jam} · ${gempa.kedalamanKm} km',
                  style: text.bodySmall?.copyWith(color: Colors.white54),
                ),
              ],
            ),
          ),
          if (gempa.berpotensiTsunami)
            const Padding(
              padding: EdgeInsets.only(left: 8),
              child: Tooltip(
                message: 'Berpotensi tsunami',
                child: Icon(Icons.tsunami, color: Color(0xFFEF4444)),
              ),
            ),
        ],
      ),
    );
  }
}
