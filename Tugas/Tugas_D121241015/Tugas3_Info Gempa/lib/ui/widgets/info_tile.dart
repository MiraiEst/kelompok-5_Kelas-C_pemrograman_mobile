import 'package:material_ui/material_ui.dart';

/// Kotak kecil berisi satu angka/informasi (kedalaman, koordinat, dll).
class InfoTile extends StatelessWidget {
  const InfoTile({
    super.key,
    required this.icon,
    required this.label,
    required this.nilai,
    this.satuan,
    this.keterangan,
  });

  final IconData icon;
  final String label;
  final String nilai;
  final String? satuan;
  final String? keterangan;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF131C2E),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: const Color(0xFF7AA2F7)),
          const SizedBox(height: 12),
          Text(
            label.toUpperCase(),
            style: text.labelSmall?.copyWith(color: Colors.white54, letterSpacing: 1),
          ),
          const SizedBox(height: 4),
          Text.rich(
            TextSpan(
              text: nilai,
              style: text.titleLarge?.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
              children: [
                if (satuan != null)
                  TextSpan(
                    text: ' $satuan',
                    style: text.bodySmall?.copyWith(color: Colors.white54),
                  ),
              ],
            ),
          ),
          if (keterangan != null) ...[
            const SizedBox(height: 2),
            Text(keterangan!, style: text.bodySmall?.copyWith(color: Colors.white54)),
          ],
        ],
      ),
    );
  }
}
