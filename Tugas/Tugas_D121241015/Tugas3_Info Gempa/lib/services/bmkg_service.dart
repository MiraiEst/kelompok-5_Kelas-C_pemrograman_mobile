import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/laporan_gempa.dart';

/// Error yang pesannya aman ditampilkan langsung ke pengguna.
class BmkgException implements Exception {
  const BmkgException(this.pesan);
  final String pesan;

  @override
  String toString() => pesan;
}

/// Satu-satunya file yang memanggil HTTP.
///
/// Sumber: Data Terbuka BMKG (https://data.bmkg.go.id/gempabumi/), gratis
/// dan tanpa API key.
class BmkgService {
  BmkgService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  static const _base = 'https://data.bmkg.go.id/DataMKG/TEWS';
  static const _timeout = Duration(seconds: 10);

  /// Mengambil gempa terbaru dan 15 gempa M 5.0+ terkini sekaligus.
  Future<LaporanGempa> ambilLaporan() async {
    final hasil = await Future.wait([
      _getJson('autogempa.json'),
      _getJson('gempaterkini.json'),
    ]);
    try {
      return LaporanGempa.fromJson(
        terbaruJson: hasil[0],
        terkiniJson: hasil[1],
        diambilPada: DateTime.now(),
      );
    } catch (_) {
      throw const BmkgException(
        'Format data dari BMKG berubah atau rusak. Coba lagi nanti.',
      );
    }
  }

  Future<Map<String, dynamic>> _getJson(String file) async {
    final http.Response res;
    try {
      res = await _client.get(Uri.parse('$_base/$file')).timeout(_timeout);
    } on TimeoutException {
      throw const BmkgException(
        'Server BMKG terlalu lama merespons. Periksa koneksi lalu coba lagi.',
      );
    } on http.ClientException {
      throw const BmkgException(
        'Tidak dapat terhubung ke internet. Periksa koneksi Anda.',
      );
    }

    if (res.statusCode != 200) {
      throw BmkgException(
        'Server BMKG sedang bermasalah (kode ${res.statusCode}). Coba lagi nanti.',
      );
    }
    try {
      return jsonDecode(res.body) as Map<String, dynamic>;
    } on FormatException {
      throw const BmkgException('Data dari BMKG tidak dapat dibaca.');
    }
  }

  void dispose() => _client.close();
}
