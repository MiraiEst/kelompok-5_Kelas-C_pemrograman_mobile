import 'package:material_ui/material_ui.dart';

import '../../models/laporan_gempa.dart';
import '../../services/bmkg_service.dart';
import '../widgets/format.dart';
import '../widgets/gempa_list_item.dart';
import '../widgets/gempa_utama_card.dart';
import '../widgets/info_tile.dart';
import '../widgets/judul_bagian.dart';
import '../widgets/shakemap_card.dart';
import '../widgets/status_views.dart';

enum _Status { loading, sukses, error }

/// Satu-satunya halaman aplikasi. Mengatur state (loading / sukses / error)
/// dan meneruskan data ke widget lewat constructor.
class GempaScreen extends StatefulWidget {
  const GempaScreen({super.key, this.service});

  /// Bisa diganti saat testing.
  final BmkgService? service;

  @override
  State<GempaScreen> createState() => _GempaScreenState();
}

class _GempaScreenState extends State<GempaScreen> {
  late final BmkgService _service = widget.service ?? BmkgService();

  _Status _status = _Status.loading;
  LaporanGempa? _laporan;
  String _pesanError = '';

  @override
  void initState() {
    super.initState();
    _muatData();
  }

  @override
  void dispose() {
    if (widget.service == null) _service.dispose();
    super.dispose();
  }

  Future<void> _muatData() async {
    // Data lama tetap tampil saat diperbarui; loading penuh hanya saat kosong.
    if (_laporan == null) setState(() => _status = _Status.loading);
    try {
      final laporan = await _service.ambilLaporan();
      if (!mounted) return;
      setState(() {
        _laporan = laporan;
        _status = _Status.sukses;
      });
    } on BmkgException catch (e) {
      _tampilkanError(e.pesan);
    } catch (_) {
      _tampilkanError('Terjadi kesalahan yang tidak terduga. Coba lagi.');
    }
  }

  void _tampilkanError(String pesan) {
    if (!mounted) return;
    if (_laporan != null) {
      // Sudah ada data: tetap tampilkan, beri tahu lewat snackbar.
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(pesan)));
      return;
    }
    setState(() {
      _pesanError = pesan;
      _status = _Status.error;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Info Gempa', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          if (_status == _Status.sukses)
            IconButton(
              tooltip: 'Perbarui',
              onPressed: _muatData,
              icon: const Icon(Icons.refresh),
            ),
        ],
      ),
      body: switch (_status) {
        _Status.loading => const LoadingView(),
        _Status.error => ErrorView(pesan: _pesanError, onCobaLagi: _muatData),
        _Status.sukses => RefreshIndicator(
            onRefresh: _muatData,
            child: _Konten(laporan: _laporan!),
          ),
      },
    );
  }
}

class _Konten extends StatelessWidget {
  const _Konten({required this.laporan});

  final LaporanGempa laporan;

  @override
  Widget build(BuildContext context) {
    final g = laporan.terbaru;
    final shakemap = g.shakemapUrl;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
      children: [
        GempaUtamaCard(gempa: g),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: InfoTile(
                icon: Icons.vertical_align_bottom,
                label: 'Kedalaman',
                nilai: '${g.kedalamanKm}',
                satuan: 'km',
                keterangan: g.jenisKedalaman,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: InfoTile(
                icon: Icons.place_outlined,
                label: 'Koordinat',
                nilai: g.lintang,
                keterangan: g.bujur,
              ),
            ),
          ],
        ),
        if (g.dirasakan != null) ...[
          const SizedBox(height: 12),
          InfoTile(
            icon: Icons.people_outline,
            label: 'Dirasakan',
            nilai: g.dirasakan!,
          ),
        ],
        if (shakemap != null) ...[
          const JudulBagian(judul: 'Peta Guncangan'),
          ShakemapCard(url: shakemap),
        ],
        JudulBagian(
          judul: 'Gempa M 5.0+ Terkini',
          keterangan: '${laporan.terkini.length} kejadian · '
              'terbesar M ${laporan.magnitudoTerbesar.toStringAsFixed(1)}',
        ),
        for (final gempa in laporan.terkini) ...[
          GempaListItem(gempa: gempa),
          const SizedBox(height: 10),
        ],
        const SizedBox(height: 12),
        Text(
          'Sumber data: BMKG · diperbarui ${jamMenit(laporan.diambilPada)}',
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.white38, fontSize: 12),
        ),
      ],
    );
  }
}
