import 'package:flutter/material.dart';

import '../../models/book.dart';
import 'book_cover.dart';
import 'library_colors.dart';

/// Kartu buku di rak (grid): sampul, peringkat, judul, penulis, tahun.
class BookCard extends StatelessWidget {
  final Book book;
  final int rank;

  const BookCard({super.key, required this.book, required this.rank});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Stack(
            children: [
              LayoutBuilder(
                builder: (_, c) =>
                    BookCover(url: book.coverUrl, width: c.maxWidth, height: c.maxHeight),
              ),
              Positioned(
                top: 8,
                left: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: LibraryColors.paper.withValues(alpha: 0.92),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text('#$rank',
                      style: const TextStyle(
                          color: LibraryColors.green, fontSize: 11, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Text(
          book.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: LibraryColors.serif
              .copyWith(fontSize: 14, fontWeight: FontWeight.bold, height: 1.2),
        ),
        const SizedBox(height: 3),
        Text(
          book.authorText,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(color: LibraryColors.inkSoft, fontSize: 12),
        ),
        const SizedBox(height: 3),
        Text(
          '${book.firstPublishYear ?? '-'} · ${book.editionCount} edisi',
          style: const TextStyle(color: LibraryColors.gold, fontSize: 11, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
