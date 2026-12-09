/// Satu kejadian gempa dari API BMKG.
///
/// Immutable: semua field `final` dan konstruktornya `const`.
/// Dibuat dari JSON lewat factory [Gempa.fromJson].
class Gempa {
  const Gempa({
    required this.waktu,
    required this.tanggal,
    required this.jam,
    required this.magnitudo,
    required this.kedalamanKm,
    required this.wilayah,
    required this.lintang,
    required this.bujur,
    required this.potensi,
    this.dirasakan,
    this.shakemap,
  });

  /// Waktu kejadian (UTC dari API).
  final DateTime waktu;

  /// Teks tanggal & jam persis dari BMKG, mis. "08 Des 2026" dan "12:56:01 WIB".
  final String tanggal;
  final String jam;

  final double magnitudo;
  final int kedalamanKm;
  final String wilayah;
  final String lintang;
  final String bujur;
  final String potensi;

  /// Daerah yang merasakan (hanya ada di gempa terbaru, null kalau "-").
  final String? dirasakan;

  /// Nama file peta guncangan (hanya ada di gempa terbaru).
  final String? shakemap;

  factory Gempa.fromJson(Map<String, dynamic> json) {
    final dirasakan = (json['Dirasakan'] as String?)?.trim();
    final shakemap = (json['Shakemap'] as String?)?.trim();
    return Gempa(
      waktu: DateTime.parse(json['DateTime'] as String),
      tanggal: json['Tanggal'] as String,
      jam: json['Jam'] as String,
      magnitudo: double.parse(json['Magnitude'] as String),
      // "150 km" -> 150
      kedalamanKm: int.parse((json['Kedalaman'] as String).split(' ').first),
      wilayah: json['Wilayah'] as String,
      lintang: json['Lintang'] as String,
      bujur: json['Bujur'] as String,
      potensi: json['Potensi'] as String,
      dirasakan: (dirasakan == null || dirasakan.isEmpty || dirasakan == '-')
          ? null
          : dirasakan,
      shakemap: (shakemap == null || shakemap.isEmpty) ? null : shakemap,
    );
  }

  bool get berpotensiTsunami => !potensi.toLowerCase().contains('tidak');

  /// URL gambar peta guncangan dari BMKG (null kalau tidak ada).
  String? get shakemapUrl => shakemap == null
      ? null
      : 'https://data.bmkg.go.id/DataMKG/TEWS/$shakemap';

  /// Klasifikasi kedalaman menurut BMKG.
  String get jenisKedalaman {
    if (kedalamanKm < 60) return 'Dangkal';
    if (kedalamanKm <= 300) return 'Menengah';
    return 'Dalam';
  }
}
