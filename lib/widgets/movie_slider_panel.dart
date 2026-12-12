import 'package:flutter/material.dart';
import '../models/movie_models.dart';
import 'movie_details_modal.dart';

class MovieSliderPanel extends StatelessWidget {
  final List<Movie> movies;
  final Color themeColor;
  final VoidCallback onDataRefresh;

  MovieSliderPanel({
    Key? key,
    required this.movies,
    required this.themeColor,
    required this.onDataRefresh,
  }) : super(key: key);

  final PageController _pageController = PageController(viewportFraction: 0.85);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 155,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Stack(
        alignment: Alignment.center,
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: movies.length,
            itemBuilder: (context, idx) {
              final movie = movies[idx];
              return GestureDetector(
                onTap: () => MovieDetailsModal.show(context, movie, themeColor, onDataRefresh),
                child: Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  child: Padding(
                    padding: const EdgeInsets.all(14.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(movie.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15), maxLines: 1, overflow: TextOverflow.ellipsis),
                        const SizedBox(height: 4),
                        Text(movie.genres, style: TextStyle(color: themeColor, fontSize: 12, fontWeight: FontWeight.w600), maxLines: 1, overflow: TextOverflow.ellipsis),
                        const SizedBox(height: 6),
                        Text(movie.overview, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11, color: Colors.grey)),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
          Positioned(
            left: 2,
            child: CircleAvatar(
              radius: 14, backgroundColor: Colors.black45,
              child: IconButton(padding: EdgeInsets.zero, icon: const Icon(Icons.chevron_left, color: Colors.white, size: 18), onPressed: () => _pageController.previousPage(duration: const Duration(milliseconds: 250), curve: Curves.easeIn)),
            ),
          ),
          Positioned(
            right: 2,
            child: CircleAvatar(
              radius: 14, backgroundColor: Colors.black45,
              child: IconButton(padding: EdgeInsets.zero, icon: const Icon(Icons.chevron_right, color: Colors.white, size: 18), onPressed: () => _pageController.nextPage(duration: const Duration(milliseconds: 250), curve: Curves.easeIn)),
            ),
          )
        ],
      ),
    );
  }
}
