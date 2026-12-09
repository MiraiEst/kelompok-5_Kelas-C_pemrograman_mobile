import 'package:material_ui/material_ui.dart';

import 'ui/screens/gempa_screen.dart';

void main() => runApp(const InfoGempaApp());

class InfoGempaApp extends StatelessWidget {
  const InfoGempaApp({super.key});

  @override
  Widget build(BuildContext context) {
    const latar = Color(0xFF0B1220);
    return MaterialApp(
      title: 'Info Gempa',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7AA2F7),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: latar,
        appBarTheme: const AppBarTheme(backgroundColor: latar, centerTitle: false),
      ),
      home: const GempaScreen(),
    );
  }
}
