import 'package:flutter/material.dart';

import 'ui/screens/book_screen.dart';

void main() => runApp(const BukuApp());

class BukuApp extends StatelessWidget {
  const BukuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Perpustakaan Kita',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF1F4D3A),
      ),
      home: const BookScreen(),
    );
  }
}
