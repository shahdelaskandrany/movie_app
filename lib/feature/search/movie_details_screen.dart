import 'package:flutter/material.dart';
import 'package:movies/widgets/movie_model.dart';
import 'package:movies/widgets/movie_service.dart';

class MovieDetailsScreen extends StatefulWidget {
  final Map movie;

  const MovieDetailsScreen({super.key, required this.movie});

  @override
  State<MovieDetailsScreen> createState() => _MovieDetailsScreenState();
}

class _MovieDetailsScreenState extends State<MovieDetailsScreen> {
  bool isFavorite = false;

  @override
  void initState() {
    super.initState();
    _loadFavoriteStatus();
  }

  Future<void> _loadFavoriteStatus() async {
    var id = widget.movie["id"];
    bool favorite = await MovieService.checkIsFavorite(id);
    setState(() {
      isFavorite = favorite;
    });
  }

  Future<void> toggleFavorite() async {
    setState(() {
      isFavorite = !isFavorite;
    });

    var id = widget.movie["id"];
    var name = widget.movie["title"];
    var rating = widget.movie["rating"] is num
        ? widget.movie["rating"].toDouble()
        : double.tryParse(widget.movie["rating"].toString()) ?? 0.0;
    var year = widget.movie["year"]?.toString() ?? "";
    var url = widget.movie["medium_cover_image"] ?? widget.movie["small_cover_image"] ?? widget.movie["large_cover_image"] ?? "";

    if (isFavorite) {
      // Add to Watch List
      await MovieService.addToFavorite(MovieModel(
        movieId: id,
        name: name,
        rating: rating,
        year: year,
        imageURL: url,
      ));
    } else {
      // Remove from Watch List
      await MovieService.removeFromFavorite(id);
    }
    // بعد العملية، يفضل تحدث حالة الـ Favorite
    await _loadFavoriteStatus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121312),
      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          widget.movie["title"] ?? "",
          style: const TextStyle(color: Colors.white),
        ),
        actions: [
          IconButton(
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: Color(0XFFF6BD00),
            ),
            onPressed: toggleFavorite,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                widget.movie["large_cover_image"] ??
                    widget.movie["medium_cover_image"] ??
                    widget.movie["small_cover_image"] ??
                    "",
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.broken_image, color: Colors.white, size: 100),
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.movie["title"] ?? "",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const Icon(Icons.star, color: Colors.amber),
                  const SizedBox(width: 5),
                  Text(
                    widget.movie["rating"]?.toString() ?? "",
                    style: const TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Year: ${widget.movie["year"] ?? ""}",
                style: const TextStyle(color: Colors.grey, fontSize: 16),
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                widget.movie["summary"] ?? "No description available.",
                style: const TextStyle(color: Colors.white70, fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
