import 'gempa.dart';

/// Semua data yang ditampilkan di halaman: gempa terbaru + daftar gempa
/// M 5.0+ terkini. Immutable.
class LaporanGempa {
  const LaporanGempa({
    required this.terbaru,
    required this.terkini,
    required this.diambilPada,
  });

  final Gempa terbaru;
  final List<Gempa> terkini;

  /// Waktu data berhasil diambil dari API.
  final DateTime diambilPada;

  /// Respons autogempa.json: {"Infogempa": {"gempa": {...}}}
  factory LaporanGempa.fromJson({
    required Map<String, dynamic> terbaruJson,
    required Map<String, dynamic> terkiniJson,
    required DateTime diambilPada,
  }) {
    final terbaru = Gempa.fromJson(
      (terbaruJson['Infogempa'] as Map<String, dynamic>)['gempa']
          as Map<String, dynamic>,
    );
    final daftar =
        (terkiniJson['Infogempa'] as Map<String, dynamic>)['gempa']
            as List<dynamic>;
    return LaporanGempa(
      terbaru: terbaru,
      terkini: List.unmodifiable(
        daftar.map((e) => Gempa.fromJson(e as Map<String, dynamic>)),
      ),
      diambilPada: diambilPada,
    );
  }

  /// Magnitudo terbesar di daftar terkini.
  double get magnitudoTerbesar =>
      terkini.fold(0, (maks, g) => g.magnitudo > maks ? g.magnitudo : maks);
}
