import 'package:material_ui/material_ui.dart';

import '../../models/gempa.dart';
import 'format.dart';

/// Kartu besar berisi gempa terbaru.
class GempaUtamaCard extends StatelessWidget {
  const GempaUtamaCard({super.key, required this.gempa});

  final Gempa gempa;

  @override
  Widget build(BuildContext context) {
    final warna = warnaMagnitudo(gempa.magnitudo);
    final text = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [warna.withValues(alpha: 0.35), const Color(0xFF1B2A44)],
        ),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.sensors, size: 18, color: Colors.white70),
              const SizedBox(width: 6),
              Text('Gempa Terbaru', style: text.labelLarge?.copyWith(color: Colors.white70)),
              const Spacer(),
              Text(
                waktuRelatif(gempa.waktu),
                style: text.labelMedium?.copyWith(color: Colors.white60),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                gempa.magnitudo.toStringAsFixed(1),
                style: text.displayLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w300,
                  height: 1,
                ),
              ),
              const SizedBox(width: 8),
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  'SR',
                  style: text.titleLarge?.copyWith(color: warna, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            gempa.wilayah,
            style: text.titleMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          Text(
            '${gempa.tanggal} · ${gempa.jam}',
            style: text.bodyMedium?.copyWith(color: Colors.white60),
          ),
          const SizedBox(height: 16),
          _PotensiPill(potensi: gempa.potensi, bahaya: gempa.berpotensiTsunami),
        ],
      ),
    );
  }
}

class _PotensiPill extends StatelessWidget {
  const _PotensiPill({required this.potensi, required this.bahaya});

  final String potensi;
  final bool bahaya;

  @override
  Widget build(BuildContext context) {
    final warna = bahaya ? const Color(0xFFEF4444) : const Color(0xFF22C55E);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: warna.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(bahaya ? Icons.warning_amber_rounded : Icons.check_circle_outline,
              size: 16, color: warna),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              potensi,
              style: TextStyle(color: warna, fontWeight: FontWeight.w600, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}
