import 'package:flutter/material.dart';
import 'screens/movie_chat_screen.dart';

void main() {
  runApp(const LocalMovieAgentApp());
}

class LocalMovieAgentApp extends StatefulWidget {
  const LocalMovieAgentApp({super.key});

  @override
  State<LocalMovieAgentApp> createState() => _LocalMovieAgentAppState();
}

class _LocalMovieAgentAppState extends State<LocalMovieAgentApp> {
  bool _isDarkMode = true;
  Color _themeColor = Colors.deepPurple;

  final List<Color> _themePalette = [
    Colors.deepPurple, Colors.blue, Colors.teal, Colors.green,
    Colors.amber, Colors.orange, Colors.deepOrange, Colors.red,
    Colors.pink, Colors.purple, Colors.indigo, Colors.blueGrey,
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TMDb Local Agent',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: _isDarkMode ? Brightness.dark : Brightness.light,
        primaryColor: _themeColor,
        colorScheme: ColorScheme.fromSeed(seedColor: _themeColor, brightness: _isDarkMode ? Brightness.dark : Brightness.light),
        useMaterial3: true,
      ),
      home: MovieChatScreen(
        isDarkMode: _isDarkMode,
        themeColor: _themeColor,
        themeColors: _themePalette,
        onThemeChanged: (color) => setState(() => _themeColor = color),
        onModeChanged: (val) => setState(() => _isDarkMode = val),
      ),
    );
  }
}
