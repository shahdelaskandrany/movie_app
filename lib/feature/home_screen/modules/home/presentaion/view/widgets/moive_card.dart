import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:movies/core/cache/history_helper.dart';
import 'package:movies/feature/home_screen/modules/movie_details/data/models/movie_details_response.dart';
import '../../../../movie_details/presntation/details/movie_details_page.dart';

class MovieCard extends StatelessWidget {
  final Movie movie;

  const MovieCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Bounceable(
      onTap: () async {
        await HistoryHelper.addToHistory(
          movie.title ?? "",
          movie.mediumCoverImage ?? "",
          movie.rating?.toString() ?? "0.0",
        );
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => MovieDetailsPage(movieId: movie.id),
          ),
        );
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          children: [
            Image.network(
              movie.mediumCoverImage ?? "",
              fit: BoxFit.cover,
              width: 120,
              height: 180,
              errorBuilder: (context, error, stackTrace) =>
                  Container(color: Colors.grey, width: 120, height: 180),
            ),
            // تقييم الفيلم فوق الصورة
            Positioned(
              top: 8,
              left: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.star, size: 14, color: Colors.amber),
                    const SizedBox(width: 2),
                    Text(
                      movie.rating?.toStringAsFixed(1) ?? "0.0",
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
