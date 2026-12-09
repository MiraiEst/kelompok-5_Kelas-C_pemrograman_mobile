import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/subject.dart';

/// Satu-satunya tempat yang memanggil HTTP (Open Library, gratis tanpa API key).
class BookService {
  static const _baseUrl = 'https://openlibrary.org/subjects';

  Future<Subject> fetchSubject(String subjectKey, {int limit = 12}) async {
    final uri = Uri.parse('$_baseUrl/$subjectKey.json?limit=$limit');
    final http.Response response;
    try {
      response = await http.get(uri).timeout(const Duration(seconds: 30));
    } catch (_) {
      throw Exception('Tidak dapat terhubung ke server. Periksa koneksi internet Anda.');
    }
    if (response.statusCode != 200) {
      throw Exception('Server merespons dengan kode ${response.statusCode}.');
    }
    return Subject.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  }
}
