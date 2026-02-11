import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/cache/cashe_helper.dart';
import 'package:movies/feature/authuntication/rest_password/api_constants.dart';
import 'package:movies/feature/authuntication/rest_password/end_point1.dart';
import 'movie_model.dart';

class MovieService {
  static Future<List<MovieModel>> getFavoriteList() async {
    final token = CacheHelper.getString("token") ?? '';
    final url = Uri.parse(ApiConstants.baseUrl + EndPoints.favoriteList);

    final response = await http.get(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body)["data"];
      return data.map((e) => MovieModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load watch list");
    }
  }

  static Future<bool> addToFavorite(MovieModel model) async {
    final token = CacheHelper.getString("token") ?? '';
    final url = Uri.parse(ApiConstants.baseUrl + EndPoints.addToFavorite);
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(model.toJson()),
    );
    if (response.statusCode != 201) {
      return false;
    }
    return true;
  }

  static Future<bool> removeFromFavorite(int id) async {
    final token = CacheHelper.getString("token") ?? '';
    final url = Uri.parse("${ApiConstants.baseUrl}${EndPoints.removeFromFavorite}/$id");
    final response = await http.delete(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );
    if (response.statusCode != 200) {
      return false;
    }
    return true;
  }

  static Future<bool> checkIsFavorite(int id) async {
    final token = CacheHelper.getString("token") ?? '';
    final url = Uri.parse("${ApiConstants.baseUrl}${EndPoints.isFavorite}/$id");
    final response = await http.get(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );
    if (response.statusCode == 200) {
      final dynamic rawData = jsonDecode(response.body)["data"];
      final bool data = rawData == true || rawData == "true";
      return data;
    }
    return false;
  }
}
