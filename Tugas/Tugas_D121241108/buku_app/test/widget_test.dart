import 'package:buku_app/models/subject.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Subject.fromJson mem-parse respons Open Library', () {
    final subject = Subject.fromJson({
      'name': 'fantasy',
      'work_count': 15044,
      'works': [
        {
          'title': 'Alice',
          'authors': [
            {'name': 'Lewis Carroll'}
          ],
          'cover_id': 10527843,
          'first_publish_year': 1865,
          'edition_count': 3549,
        },
        {'title': 'Tanpa data'},
      ],
    });

    expect(subject.workCount, 15044);
    expect(subject.books.length, 2);
    expect(subject.books.first.authorText, 'Lewis Carroll');
    expect(subject.books.first.coverUrl, contains('10527843'));
    expect(subject.books.last.authorText, 'Penulis tidak diketahui');
    expect(subject.books.last.coverUrl, isNull);
    expect(subject.oldestYear, 1865);
  });
}
