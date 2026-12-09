import 'package:flutter/material.dart';

import 'library_colors.dart';

/// Sampul buku dengan bayangan; placeholder jika tidak ada / gagal dimuat.
class BookCover extends StatelessWidget {
  final String? url;
  final double width;
  final double height;

  const BookCover({super.key, required this.url, required this.width, required this.height});

  @override
  Widget build(BuildContext context) {
    final placeholder = Container(
      color: LibraryColors.greenLight,
      child: const Icon(Icons.menu_book_rounded, color: Colors.white54, size: 32),
    );

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        boxShadow: const [
          BoxShadow(color: Color(0x33000000), blurRadius: 12, offset: Offset(0, 6)),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: url == null
            ? placeholder
            : Image.network(
                url!,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => placeholder,
                loadingBuilder: (_, child, progress) => progress == null ? child : placeholder,
              ),
      ),
    );
  }
}
