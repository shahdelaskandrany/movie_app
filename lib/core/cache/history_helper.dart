import 'dart:convert';
import 'cashe_helper.dart';

class HistoryHelper {
  static const String key = 'movie_history';

  static List<Map<String, String>> getHistory() {
    final rawList = CacheHelper.getStringList(key) ?? [];
    return rawList.map((e) => Map<String, String>.from(jsonDecode(e))).toList();
  }

  static Future<void> addToHistory(String movieTitle, String movieImageUrl, String rating) async {
    final history = getHistory();
    if (!history.any((element) => element['title'] == movieTitle)) {
      history.add({
        'title': movieTitle,
        'imageUrl': movieImageUrl,
        'rating': rating, // ضيف التقييم هنا
      });
      final encoded = history.map((e) => jsonEncode(e)).toList();
      await CacheHelper.saveStringList(key, encoded);
    }
  }

  static Future<void> clearHistory() async {
    await CacheHelper.remove(key);
  }
  static Future<void> updateHistory(List<Map<String, String>> list) async {
    final encoded = list.map((e) => jsonEncode(e)).toList();
    await CacheHelper.saveStringList(key, encoded);
  }



}
