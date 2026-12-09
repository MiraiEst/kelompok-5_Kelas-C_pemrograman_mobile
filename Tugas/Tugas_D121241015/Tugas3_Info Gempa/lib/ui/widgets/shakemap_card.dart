import 'package:material_ui/material_ui.dart';

/// Peta guncangan (shakemap) gempa terbaru dari BMKG.
class ShakemapCard extends StatelessWidget {
  const ShakemapCard({super.key, required this.url});

  final String url;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: ColoredBox(
        color: const Color(0xFF131C2E),
        child: Image.network(
          url,
          fit: BoxFit.contain,
          loadingBuilder: (context, child, progress) => progress == null
              ? child
              : const SizedBox(
                  height: 220,
                  child: Center(child: CircularProgressIndicator()),
                ),
          errorBuilder: (context, error, stack) => const SizedBox(
            height: 120,
            child: Center(
              child: Text(
                'Peta guncangan tidak dapat dimuat.',
                style: TextStyle(color: Colors.white54),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
