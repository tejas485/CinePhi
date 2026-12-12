import 'package:flutter/material.dart';
import '../models/movie_models.dart';
import 'movie_details_modal.dart';

class FavoritesTabView extends StatelessWidget {
  final List<Movie> favorites;
  final Color themeColor;
  final VoidCallback onUIRefresh;

  const FavoritesTabView({
    Key? key,
    required this.favorites,
    required this.themeColor,
    required this.onUIRefresh,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (favorites.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.favorite_border, size: 40, color: Colors.grey),
            SizedBox(height: 8),
            Text("Favorites list is empty", style: TextStyle(color: Colors.grey)),
          ],
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: favorites.length,
      itemBuilder: (context, idx) {
        final item = favorites[idx];
        return Card(
          child: ListTile(
            leading: Icon(Icons.star, color: themeColor),
            title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(item.genres),
            onTap: () => MovieDetailsModal.show(context, item, themeColor, onUIRefresh),
          ),
        );
      },
    );
  }
}
