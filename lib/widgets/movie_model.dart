class MovieModel {
  final int movieId;
  final String name;
  final double rating;
  final String year;
  final String imageURL;

  MovieModel({
    required this.movieId,
    required this.name,
    required this.rating,
    required this.year,
    required this.imageURL,
  });

  Map<String, dynamic> toJson() {
    return {
      'movieId': movieId,
      'name': name,
      'imageURL': imageURL,
      'year': year,
      'rating': rating,
    };
  }

  factory MovieModel.fromJson(Map<String, dynamic> json) {
    return MovieModel(
      movieId: json['movieId'] is int
          ? json['movieId']
          : int.tryParse(json['movieId'].toString()) ?? 0,
      name: json['name']?.toString() ?? "",
      imageURL: json['imageURL']?.toString() ?? "",
      year: json['year']?.toString() ?? "",
      rating: (json['rating'] is num)
          ? (json['rating'] as num).toDouble()
          : double.tryParse(json['rating'].toString()) ?? 0.0,
    );
  }
}
