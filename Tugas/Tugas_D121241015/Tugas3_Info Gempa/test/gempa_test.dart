import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:info_gempa/models/gempa.dart';
import 'package:info_gempa/services/bmkg_service.dart';
import 'package:info_gempa/ui/screens/gempa_screen.dart';
import 'package:material_ui/material_ui.dart';

// Contoh respons asli BMKG (disingkat).
const _gempaJson = {
  'Tanggal': '08 Des 2026',
  'Jam': '12:56:01 WIB',
  'DateTime': '2026-12-08T05:56:01+00:00',
  'Coordinates': '-7.62,128.15',
  'Lintang': '7.62 LS',
  'Bujur': '128.15 BT',
  'Magnitude': '5.4',
  'Kedalaman': '150 km',
  'Wilayah': '71 km TimurLaut MALUKUBRTDAYA',
  'Potensi': 'Tidak berpotensi tsunami',
  'Dirasakan': '-',
  'Shakemap': '20261208125837.mmi.jpg',
};

String _body(String path) => jsonEncode({
      'Infogempa': {
        'gempa': path.endsWith('autogempa.json') ? _gempaJson : [_gempaJson, _gempaJson],
      },
    });

BmkgService _service(int statusCode) => BmkgService(
      client: MockClient(
        (req) async => http.Response(_body(req.url.path), statusCode),
      ),
    );

void main() {
  group('Gempa.fromJson', () {
    test('mengubah teks API menjadi tipe yang tepat', () {
      final g = Gempa.fromJson(_gempaJson);
      expect(g.magnitudo, 5.4);
      expect(g.kedalamanKm, 150);
      expect(g.jenisKedalaman, 'Menengah');
      expect(g.waktu, DateTime.utc(2026, 12, 8, 5, 56, 1));
      expect(g.dirasakan, isNull); // "-" dianggap kosong
      expect(g.berpotensiTsunami, isFalse);
      expect(g.shakemapUrl, 'https://data.bmkg.go.id/DataMKG/TEWS/20261208125837.mmi.jpg');
    });
  });

  group('GempaScreen', () {
    testWidgets('loading lalu sukses menampilkan data dari API', (tester) async {
      await tester.pumpWidget(MaterialApp(home: GempaScreen(service: _service(200))));
      expect(find.text('Mengambil data gempa dari BMKG…'), findsOneWidget);

      await tester.pumpAndSettle();
      expect(find.text('5.4'), findsWidgets);
      expect(find.text('71 km TimurLaut MALUKUBRTDAYA'), findsWidgets);
    });

    testWidgets('error menampilkan pesan dan tombol coba lagi', (tester) async {
      await tester.pumpWidget(MaterialApp(home: GempaScreen(service: _service(500))));
      await tester.pumpAndSettle();

      expect(find.text('Gagal memuat data'), findsOneWidget);
      expect(find.textContaining('kode 500'), findsOneWidget);
      expect(find.text('Coba Lagi'), findsOneWidget);
    });
  });
}
