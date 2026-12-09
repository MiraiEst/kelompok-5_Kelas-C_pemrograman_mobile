import 'package:material_ui/material_ui.dart';

/// Warna sesuai kekuatan gempa.
Color warnaMagnitudo(double m) {
  if (m >= 6) return const Color(0xFFEF4444); // merah
  if (m >= 5) return const Color(0xFFF97316); // oranye
  if (m >= 4) return const Color(0xFFEAB308); // kuning
  return const Color(0xFF22C55E); // hijau
}

/// "5 menit lalu", "3 jam lalu", "2 hari lalu".
String waktuRelatif(DateTime waktu, {DateTime? sekarang}) {
  final selisih = (sekarang ?? DateTime.now()).difference(waktu);
  if (selisih.inMinutes < 1) return 'Baru saja';
  if (selisih.inMinutes < 60) return '${selisih.inMinutes} menit lalu';
  if (selisih.inHours < 24) return '${selisih.inHours} jam lalu';
  return '${selisih.inDays} hari lalu';
}

String jamMenit(DateTime waktu) {
  final w = waktu.toLocal();
  String dua(int n) => n.toString().padLeft(2, '0');
  return '${dua(w.hour)}:${dua(w.minute)}';
}
