import 'book.dart';

/// Hasil satu subjek (genre) dari Open Library beserta daftar bukunya.
class Subject {
  final String name;
  final int workCount;
  final List<Book> books;

  const Subject({
    required this.name,
    required this.workCount,
    required this.books,
  });

  factory Subject.fromJson(Map<String, dynamic> json) {
    return Subject(
      name: json['name'] as String? ?? '-',
      workCount: json['work_count'] as int? ?? 0,
      books: List.unmodifiable(
        (json['works'] as List<dynamic>? ?? [])
            .map((w) => Book.fromJson(w as Map<String, dynamic>)),
      ),
    );
  }

  /// Tahun terbit pertama paling tua di antara buku yang diambil.
  int? get oldestYear {
    final years = books.map((b) => b.firstPublishYear).whereType<int>();
    return years.isEmpty ? null : years.reduce((a, b) => a < b ? a : b);
  }
}
