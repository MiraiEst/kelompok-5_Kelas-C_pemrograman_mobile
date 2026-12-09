/// Satu karya buku dari Open Library Subjects API.
class Book {
  final String title;
  final List<String> authors;
  final int? coverId;
  final int? firstPublishYear;
  final int editionCount;

  const Book({
    required this.title,
    required this.authors,
    required this.coverId,
    required this.firstPublishYear,
    required this.editionCount,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      title: json['title'] as String? ?? 'Tanpa judul',
      authors: (json['authors'] as List<dynamic>? ?? [])
          .map((a) => (a as Map<String, dynamic>)['name'] as String? ?? '')
          .where((name) => name.isNotEmpty)
          .toList(),
      coverId: json['cover_id'] as int?,
      firstPublishYear: json['first_publish_year'] as int?,
      editionCount: json['edition_count'] as int? ?? 0,
    );
  }

  String get authorText => authors.isEmpty ? 'Penulis tidak diketahui' : authors.join(', ');

  String? get coverUrl =>
      coverId == null ? null : 'https://covers.openlibrary.org/b/id/$coverId-M.jpg';
}
