import 'dart:convert';
import '../../core/services/ApiService.dart';
import '../../core/constanst/app_endpoints.dart';
import '../models/favoriteModel.dart';

class FavoriteService {
  static Future<List<FavoriteModel>> getFavorites() async {
    final response = await ApiClient.get(ApiEndpoints.favorites);
    final data = jsonDecode(response.body)['data'];
    return data.map<FavoriteModel>((e) => FavoriteModel.fromJson(e)).toList();
  }

  static Future<void> addFavorite(int movieId) async {
    await ApiClient.post(ApiEndpoints.favorites, {"movie_id": movieId});
  }

  /// 💔 Remove favorite
  static Future<void> removeFavorite(int movieId) async {
    await ApiClient.delete("${ApiEndpoints.favorites}/$movieId");
  }
}
