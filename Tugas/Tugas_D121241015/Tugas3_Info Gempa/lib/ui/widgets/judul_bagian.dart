import 'package:material_ui/material_ui.dart';

/// Judul kecil di atas setiap bagian halaman.
class JudulBagian extends StatelessWidget {
  const JudulBagian({super.key, required this.judul, this.keterangan});

  final String judul;
  final String? keterangan;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 12),
      child: Row(
        children: [
          Text(
            judul,
            style: text.titleMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          const Spacer(),
          if (keterangan != null)
            Text(keterangan!, style: text.labelMedium?.copyWith(color: Colors.white54)),
        ],
      ),
    );
  }
}
