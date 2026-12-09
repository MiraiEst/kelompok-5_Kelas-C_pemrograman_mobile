import 'package:flutter/material.dart';

import '../../models/subject.dart';
import '../../services/book_service.dart';
import '../widgets/book_card.dart';
import '../widgets/featured_book_card.dart';
import '../widgets/library_colors.dart';
import '../widgets/stat_card.dart';
import '../widgets/state_views.dart';

/// Halaman utama: memegang state loading / sukses / error.
class BookScreen extends StatefulWidget {
  const BookScreen({super.key});

  @override
  State<BookScreen> createState() => _BookScreenState();
}

class _BookScreenState extends State<BookScreen> {
  // Key subjek Open Library -> label dan ikon chip.
  static const _genres = {
    'fantasy': ('Fantasi', Icons.auto_awesome),
    'science_fiction': ('Sci-Fi', Icons.rocket_launch_outlined),
    'romance': ('Romansa', Icons.favorite_border),
    'mystery': ('Misteri', Icons.search),
    'history': ('Sejarah', Icons.account_balance_outlined),
  };

  final _service = BookService();
  String _genre = 'fantasy';
  bool _loading = true;
  String? _error;
  Subject? _subject;
  DateTime? _updatedAt;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    final genre = _genre;
    try {
      final subject = await _service.fetchSubject(genre);
      if (!mounted || genre != _genre) return; // abaikan respons genre lama
      setState(() {
        _subject = subject;
        _updatedAt = DateTime.now();
        _loading = false;
      });
    } catch (e) {
      if (!mounted || genre != _genre) return;
      setState(() {
        _error = e.toString().replaceFirst('Exception: ', '');
        _loading = false;
      });
    }
  }

  void _selectGenre(String key) {
    if (key == _genre) return;
    _genre = key;
    _load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LibraryColors.paper,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 12, 0),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Selamat datang di',
                            style: TextStyle(color: LibraryColors.inkSoft, fontSize: 13)),
                        Text('Perpustakaan Kita',
                            style: LibraryColors.serif
                                .copyWith(fontSize: 26, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                  IconButton.filledTonal(
                    tooltip: 'Perbarui data',
                    onPressed: _loading ? null : _load,
                    icon: const Icon(Icons.refresh_rounded),
                    style: IconButton.styleFrom(
                      backgroundColor: LibraryColors.card,
                      foregroundColor: LibraryColors.green,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 42,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: [
                  for (final entry in _genres.entries) _genreChip(entry.key, entry.value),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Expanded(child: _buildBody()),
          ],
        ),
      ),
    );
  }

  Widget _genreChip(String key, (String, IconData) genre) {
    final selected = key == _genre;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Material(
        color: selected ? LibraryColors.green : LibraryColors.card,
        shape: StadiumBorder(
          side: BorderSide(color: selected ? LibraryColors.green : LibraryColors.border),
        ),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: () => _selectGenre(key),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Icon(genre.$2,
                    size: 16, color: selected ? LibraryColors.gold : LibraryColors.inkSoft),
                const SizedBox(width: 6),
                Text(genre.$1,
                    style: TextStyle(
                      color: selected ? Colors.white : LibraryColors.ink,
                      fontWeight: FontWeight.w600,
                    )),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBody() {
    final genreLabel = _genres[_genre]!.$1;
    if (_loading) {
      return LoadingView(message: 'Menyusun rak $genreLabel...');
    }
    if (_error != null) {
      return ErrorView(message: _error!, onRetry: _load);
    }
    final subject = _subject!;
    if (subject.books.isEmpty) {
      return ErrorView(message: 'Belum ada buku untuk genre ini.', onRetry: _load);
    }
    final time = _updatedAt!;
    final hhmm =
        '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
    final shelf = subject.books.skip(1).toList();

    return RefreshIndicator(
      color: LibraryColors.green,
      onRefresh: _load,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        children: [
          FeaturedBookCard(book: subject.books.first, genreLabel: genreLabel),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: StatCard(
                  icon: Icons.collections_bookmark_outlined,
                  label: 'Total karya',
                  value: _formatNumber(subject.workCount),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: StatCard(
                  icon: Icons.history_edu,
                  label: 'Terbit tertua',
                  value: '${subject.oldestYear ?? '-'}',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: StatCard(
                  icon: Icons.schedule,
                  label: 'Diperbarui',
                  value: hhmm,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Text('Rak Populer',
                    style: LibraryColors.serif.copyWith(fontSize: 20, fontWeight: FontWeight.bold)),
              ),
              Text('${subject.books.length} buku',
                  style: const TextStyle(color: LibraryColors.inkSoft, fontSize: 12)),
            ],
          ),
          const SizedBox(height: 14),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: shelf.length,
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 180,
              mainAxisSpacing: 20,
              crossAxisSpacing: 14,
              childAspectRatio: 0.5,
            ),
            itemBuilder: (_, i) => BookCard(book: shelf[i], rank: i + 2),
          ),
          const SizedBox(height: 20),
          const Center(
            child: Text('Data bersumber dari Open Library · tarik ke bawah untuk memperbarui',
                textAlign: TextAlign.center,
                style: TextStyle(color: LibraryColors.inkSoft, fontSize: 11)),
          ),
        ],
      ),
    );
  }

  static String _formatNumber(int n) => n.toString().replaceAllMapped(
        RegExp(r'\B(?=(\d{3})+(?!\d))'),
        (_) => '.',
      );
}
