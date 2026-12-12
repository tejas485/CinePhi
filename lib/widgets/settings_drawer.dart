import 'package:flutter/material.dart';
import '../models/movie_models.dart';

class SettingsDrawer extends StatelessWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onModeChanged;
  final Color currentThemeColor;
  final List<Color> themeColors;
  final ValueChanged<Color> onThemeColorChanged;
  final double accuracy;
  final ValueChanged<double> onAccuracyChanged;
  final String retention;
  final ValueChanged<String?> onRetentionChanged;
  final List<SearchArchiveItem> archive;

  const SettingsDrawer({
    Key? key,
    required this.isDarkMode,
    required this.onModeChanged,
    required this.currentThemeColor,
    required this.themeColors,
    required this.onThemeColorChanged,
    required this.accuracy,
    required this.onAccuracyChanged,
    required this.retention,
    required this.onRetentionChanged,
    required this.archive,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          children: [
            Text("Settings Manager", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: currentThemeColor)),
            const Divider(),
            SwitchListTile(title: const Text("Dark Theme Mode"), value: isDarkMode, onChanged: onModeChanged, contentPadding: EdgeInsets.zero),
            const Divider(),
            const Text("Palette Selector (12 Colors)", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            GridView.builder(
              shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 6, mainAxisSpacing: 6, crossAxisSpacing: 6),
              itemCount: themeColors.length,
              itemBuilder: (_, idx) {
                final colorItem = themeColors[idx];
                return GestureDetector(
                  onTap: () => onThemeColorChanged(colorItem),
                  child: Container(decoration: BoxDecoration(color: colorItem, shape: BoxShape.circle, border: currentThemeColor == colorItem ? Border.all(color: Colors.white, width: 3) : null)),
                );
              },
            ),
            const Divider(height: 24),
            Text("NLP Search Accuracy: ${accuracy.toInt()}%", style: const TextStyle(fontWeight: FontWeight.bold)),
            Slider(value: accuracy, min: 0, max: 100, divisions: 100, activeColor: currentThemeColor, onChanged: onAccuracyChanged),
            const Divider(),
            const Text("Archive Auto-Delete Policy", style: TextStyle(fontWeight: FontWeight.bold)),
            DropdownButton<String>(
              value: retention, isExpanded: true,
              items: ['7 days', '1 month', '3 months', '6 months', '1 year', 'Never'].map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
              onChanged: onRetentionChanged,
            ),
            const Divider(height: 24),
            Text("Search Logs Vault (${archive.length})", style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            archive.isEmpty
                ? const Text("No query logs saved.", style: TextStyle(color: Colors.grey, fontSize: 12))
                : Container(
              constraints: const BoxConstraints(maxHeight: 110),
              decoration: BoxDecoration(border: Border.all(color: Colors.grey.withValues(alpha: 0.3)), borderRadius: BorderRadius.circular(8)),
              child: ListView.builder(
                shrinkWrap: true, itemCount: archive.length,
                itemBuilder: (_, i) => ListTile(dense: true, title: Text(archive[i].query, style: const TextStyle(fontSize: 12)), trailing: const Icon(Icons.history, size: 12)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
