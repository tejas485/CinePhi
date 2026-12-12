import 'dart:async';
import 'package:flutter/material.dart';
import '../models/movie_models.dart';
import '../database/mock_csv_database.dart';
import '../widgets/settings_drawer.dart';
import '../widgets/chat_tab_view.dart';
import '../widgets/favorites_tab_view.dart';

class MovieChatScreen extends StatefulWidget {
  final bool isDarkMode;
  final Color themeColor;
  final List<Color> themeColors;
  final ValueChanged<Color> onThemeChanged;
  final ValueChanged<bool> onModeChanged;

  const MovieChatScreen({
    Key? key,
    required this.isDarkMode,
    required this.themeColor,
    required this.themeColors,
    required this.onThemeChanged,
    required this.onModeChanged,
  }) : super(key: key);

  @override
  State<MovieChatScreen> createState() => _MovieChatScreenState();
}

class _MovieChatScreenState extends State<MovieChatScreen> {
  final TextEditingController _msgController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  final List<Movie> _dataset = MockCsvDatabase.getMoviesDataset();
  final List<ChatMessage> _chatMessages = [];
  final List<SearchArchiveItem> _archive = [];

  double _accuracy = 85.0;
  String _retention = 'Never';

  @override
  void initState() {
    super.initState();
    _chatMessages.add(ChatMessage(sender: "AI Agent", text: "Offline NLP Movie Engine initialized. Ask me anything about your trending movie CSV records!", timestamp: DateTime.now()));
  }

  void _submitQuery() {
    final queryText = _msgController.text.trim();
    if (queryText.isEmpty) return;

    _msgController.clear();
    setState(() {
      _chatMessages.add(ChatMessage(sender: "User", text: queryText, timestamp: DateTime.now()));
      _archive.add(SearchArchiveItem(query: queryText, timestamp: DateTime.now()));
    });
    _runRetentionPruning();
    _scrollToEnd();

    Timer(const Duration(milliseconds: 400), () {
      final results = MockCsvDatabase.queryLocalNlpEngine(queryText, _dataset);
      setState(() {
        _chatMessages.add(ChatMessage(
          sender: "AI Agent",
          text: "Processed query targeting your movies profile with an accuracy constraint of ${_accuracy.toInt()}%.",
          timestamp: DateTime.now(),
          suggestedMovies: results,
        ));
      });
      _scrollToEnd();
    });
  }

  void _runRetentionPruning() {
    if (_retention == 'Never') return;
    final cutoffMap = {'7 days': 7, '1 month': 30, '3 months': 90, '6 months': 180, '1 year': 365};
    final limitDays = cutoffMap[_retention]!;
    final now = DateTime.now();
    setState(() {
      _archive.removeWhere((item) => now.difference(item.timestamp).inDays > limitDays);
    });
  }

  void _scrollToEnd() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(_scrollController.position.maxScrollExtent, duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final favoritesList = _dataset.where((m) => m.isFavorite).toList();

    return Scaffold(
      appBar: AppBar(title: const Text("TMDb Local Matcher")),
      drawer: SettingsDrawer(
        isDarkMode: widget.isDarkMode, onModeChanged: widget.onModeChanged,
        currentThemeColor: widget.themeColor,
        themeColors: widget.themeColors,
        onThemeColorChanged: widget.onThemeChanged,
        accuracy: _accuracy, onAccuracyChanged: (val) => setState(() => _accuracy = val),
        retention: _retention, onRetentionChanged: (val) => setState(() { if (val != null) _retention = val; _runRetentionPruning(); }),
        archive: _archive,
      ),
      body: DefaultTabController(
        length: 2,
        child: Column(
          children: [
            TabBar(indicatorColor: widget.themeColor, labelColor: widget.themeColor, tabs: const [Tab(text: "AI Chat Box"), Tab(text: "Favorites List")]),
            Expanded(
              child: TabBarView(
                children: [
                  ChatTabView(chatMessages: _chatMessages, themeColor: widget.themeColor, textController: _msgController, scrollController: _scrollController, onMessageSent: _submitQuery, onUIRefresh: () => setState(() {})),
                  FavoritesTabView(favorites: favoritesList, themeColor: widget.themeColor, onUIRefresh: () => setState(() {})),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
