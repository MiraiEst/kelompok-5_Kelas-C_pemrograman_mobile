import 'package:flutter/material.dart';

import '../../models/book.dart';
import 'book_cover.dart';
import 'library_colors.dart';

/// Kartu hero: buku paling populer di genre terpilih.
class FeaturedBookCard extends StatelessWidget {
  final Book book;
  final String genreLabel;

  const FeaturedBookCard({super.key, required this.book, required this.genreLabel});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [LibraryColors.green, LibraryColors.greenLight],
        ),
      ),
      child: Row(
        children: [
          BookCover(url: book.coverUrl, width: 100, height: 150),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: LibraryColors.gold,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '★  Terpopuler · $genreLabel',
                    style: const TextStyle(
                        color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  book.title,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: LibraryColors.serif.copyWith(
                      color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold, height: 1.2),
                ),
                const SizedBox(height: 6),
                Text(
                  book.authorText,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                ),
                const SizedBox(height: 14),
                Text(
                  'Terbit ${book.firstPublishYear ?? '-'}  ·  ${book.editionCount} edisi',
                  style: const TextStyle(color: Colors.white60, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
