import 'package:flutter/material.dart';
import '../models/movie_models.dart';

class MovieDetailsModal extends StatelessWidget {
  final Movie movie;
  final Color themeColor;
  final VoidCallback onFavoriteToggled;

  const MovieDetailsModal({
    Key? key,
    required this.movie,
    required this.themeColor,
    required this.onFavoriteToggled,
  }) : super(key: key);

  static void show(BuildContext context, Movie movie, Color themeColor, VoidCallback onFavToggle) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => MovieDetailsModal(movie: movie, themeColor: themeColor, onFavoriteToggled: onFavToggle),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(movie.title, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
              ),
              IconButton(
                icon: Icon(movie.isFavorite ? Icons.favorite : Icons.favorite_border, color: movie.isFavorite ? Colors.red : null),
                onPressed: () {
                  onFavoriteToggled();
                  (context as Element).markNeedsBuild(); // Triggers atomic leaf rendering inside modal space
                },
              )
            ],
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(color: themeColor.withValues(alpha: 0.5), borderRadius: BorderRadius.circular(6)),
            child: Text(movie.genres, style: TextStyle(color: themeColor, fontWeight: FontWeight.bold, fontSize: 12)),
          ),
          const Divider(height: 32),
          _buildItemBlock("Storyline", movie.overview),
          _buildItemBlock("Starring Cast", movie.cast),
          Row(
            children: [
              Expanded(child: _buildItemBlock("Director", movie.director)),
              Expanded(child: _buildItemBlock("Runtime Duration", movie.runtime)),
            ],
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildItemBlock(String label, String body) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey, fontSize: 12)),
          const SizedBox(height: 4),
          Text(body, style: const TextStyle(fontSize: 14, height: 1.3)),
        ],
      ),
    );
  }
}
