import 'dart:convert';
import 'package:movie_app/core/services/ApiService.dart';
import 'package:movie_app/core/constanst/app_endpoints.dart';
import '../models/movieModel.dart';
class MovieService{
  static Future<List<MovieModel>> getMovies() async {
    final response = await ApiClient.get(ApiEndpoints.movies);
    final data = jsonDecode(response.body)['data'];
    return data.map<MovieModel>((e) => MovieModel.fromJson(e)).toList();
  }
}